From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] scikit-build-core: Add setup hook to handle cmake flags
Date: Fri, 08 Aug 2025 07:34:05 +0000
Message-ID: <431701.rc2262170306@nixpkgs.nixlore.dev>
In-Reply-To: <431701.rc2261645064@nixpkgs.nixlore.dev>
References: <431701@nixpkgs.nixlore.dev> <431701.rc2261645064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431701#discussion_r2262170306
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
> @@ -0,0 +1,18 @@
> +scikitBuildFlagsHook() {
> +  OLD_IFS="$IFS"
> +  IFS=';'

> can we use local IFS, otherwise LGTM.

You know @qbisi I tried that initially, and encountered very hard to diagnose issues! Check this hook:
```sh
scikitBuildFlagsHook() {
  local args=()
  local IFS=';'
  echo IFS write after setting it is \'$IFS\'
  if [[ -n "$SKBUILD_CMAKE_ARGS" ]]; then
    echo IFS in if statement now is \'$IFS\'
    read -ra existing_args <<< "$SKBUILD_CMAKE_ARGS"
    echo IFS after read -ra is \'$IFS\'
    args+=("${existing_args[@]}")
  else
    echo IFS inside \'else\' is \'$IFS\'
  fi
  echo IFS after if statement is \'$IFS\'
  args+=($cmakeFlags)
  args+=("${cmakeFlagsArray[@]}")
  echo IFS before export is \'$IFS\'
  # Something resets IFS, so it needs to be set again
  #local IFS=";"
  export SKBUILD_CMAKE_ARGS="${args[*]}"
}
```
I see with it:
```
IFS immediately after setting it is ' '
IFS inside 'else' is ' '
IFS after if statement is ' '
IFS before export is ' '
```
And I failed to reproduce the issue in a simple Bash script.
