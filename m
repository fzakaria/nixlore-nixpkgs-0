From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 02:43:07 +0000
Message-ID: <516854.rc3198656220@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3198656220
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,42 @@ in
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +      src = fetchFromGitHub {
> +        owner = "BirdeeHub";
> +        repo = "tomlua";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
> +      };

Can I replace that call with

```nix
  tomlua = final.callPackage ./tomlua { inherit lua; };
```

And add at tomlua/default.nix

```nix
{
  fetchFromGitHub,
  lua,
  nix-update-script,
  lib,
  ...
}:
lua.pkgs.toLuaModule (
  lua.stdenv.mkDerivation (finalAttrs: {
    pname = "tomlua";
    version = "1.1.4";
    __structuredAttrs = true;
    strictDeps = true;
    src = fetchFromGitHub {
      owner = "BirdeeHub";
      repo = "tomlua";
      tag = "v${finalAttrs.version}";
      hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
    };
    propagatedBuildInputs = [ (finalAttrs.passthru.luaModule or lua) ];
    env = {
      LUA = (finalAttrs.passthru.luaModule or lua).interpreter;
      LUA_INC = (finalAttrs.passthru.luaModule or lua) + "/include";
      BINDIR = placeholder "out" + "/bin";
      LIBDIR = placeholder "out" + "/lib/lua/" + (finalAttrs.passthru.luaModule or lua).luaversion;
      LUADIR = placeholder "out" + "/share/lua/" + (finalAttrs.passthru.luaModule or lua).luaversion;
      LIBFLAG =
        if (finalAttrs.passthru.luaModule or lua).stdenv.isDarwin then
          "-bundle -undefined dynamic_lookup"
        else
          "-shared";
    };
    passthru.updateScript = nix-update-script { };
    meta = {
      mainProgram = "tomlua";
      maintainers = [ lib.maintainers.birdee ];
      homepage = "https://github.com/BirdeeHub/tomlua";
      changelog = "https://github.com/BirdeeHub/tomlua/releases/tag/${finalAttrs.src.tag}";
      license = lib.licenses.mit;
      description = "Speedy toml parsing for lua, implemented in C";
    };
  })
)
```

instead?

---

Edit: ok. Did that. Tested with `nix run .\#nix-update -- luajit.pkgs.tomlua` and it works. So, should be good!
