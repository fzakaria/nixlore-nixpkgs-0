From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 23:15:00 +0000
Message-ID: <448444.rc2412136825@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2411763871@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2411763871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2412136825
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -193,10 +197,16 @@ let
> [...]
> +          # If no argument is given, it looks for a rockspec in the current directory
> +          # but some packages have several rockspecs in their source directory so
> +          # we force the use of the upper level since it is
> +          # the sole rockspec in that folder
> +          # maybe we could reestablish dependency checking via passing --rock-trees
> +          nix_debug "ROCKSPEC $rockspecFilename"
> +          export LUAROCKS_TREE_PATH=$(mktemp -d)
> +          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$LUAROCKS_TREE_PATH ''${rockspecFilename}

So, yeah. If we want to build in build phase, and install in install phase, we should probably do this, so that it will always accurately reflect the luarocks config given to luarocks in the drv

Should I use the function I just wrote or is one of these better than the function?

- Doesn't duplicate the paths, but requires eval and has the possibility of removing paths
```bash
eval "$(luarocks path --tree="$LUAROCKS_TREE_PATH" --full)"
```
- this one duplicates all the paths, but it doesnt need eval
```bash
luarocks path --tree="$LUAROCKS_TREE_PATH" --append
```
- the function I have in the PR right now, which avoids both eval, and duplication of paths
```bash
addPathForLuarocksTree() {
  local luarocks_cmd="$1"
  local which_path="$2"
  local tree="$3"
  if [[ "$tree" != /* ]]; then
    echo "Error: luarocks tree '$tree' must be an absolute path" >&2
    return 1
  fi
  local pathcmd entry
  case "$which_path" in
    LUA_PATH) pathcmd=--lr-path ;;
    LUA_CPATH) pathcmd=--lr-cpath ;;
    PATH) pathcmd=--lr-bin ;;
    *)
      echo "Error: unsupported second arg '$which_path'. Supported: LUA_PATH, LUA_CPATH, PATH" >&2
      return 1
      ;;
  esac
  local IFS_split=';'
  [[ "$which_path" == PATH ]] && IFS_split=':'
  while IFS="$IFS_split" read -r entry; do
    if [[ "$entry" == "$tree"* ]]; then
      if [[ -n "${!which_path}" ]]; then
        export "$which_path=${!which_path}$IFS_split$entry"
      else
        export "$which_path=$entry"
      fi
    fi
  done <<< "$("$luarocks_cmd" path --tree="$tree" $pathcmd)"
}
```
```bash
addPathForLuarocksTree luarocks LUA_PATH "$LUAROCKS_TREE_PATH"
addPathForLuarocksTree luarocks LUA_CPATH "$LUAROCKS_TREE_PATH"
addPathForLuarocksTree luarocks PATH "$LUAROCKS_TREE_PATH"
```
- The option of reverting to the first commit where it just builds to out in buildPhase
