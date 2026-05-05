From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Tue, 05 May 2026 13:51:59 +0000
Message-ID: <516854.rc3188956342@nixpkgs.nixlore.dev>
In-Reply-To: <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3188956342
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,37 @@ in
> [...]
> +      BINDIR = placeholder "out" + "/bin";
> +      LIBDIR = placeholder "out" + "/lib/lua/" + (finalAttrs.passthru.luaModule or lua).luaversion;
> +      LUADIR = placeholder "out" + "/share/lua/" + (finalAttrs.passthru.luaModule or lua).luaversion;
> +      LIBFLAG =
> +        if (finalAttrs.passthru.luaModule or lua).stdenv.isDarwin then
> +          "-bundle -undefined dynamic_lookup"
> +        else
> +          "-shared";

```suggestion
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
      
      propagatedBuildInputs = [ (finalAttrs.passthru.luaModule or lua) ];
```
