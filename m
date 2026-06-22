From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: add readline support on linux
Date: Mon, 22 Jun 2026 14:08:50 +0000
Message-ID: <530910.rc3452847829@nixpkgs.nixlore.dev>
In-Reply-To: <530910.patch.e201345dc45e@nixpkgs.nixlore.dev>
References: <530910@nixpkgs.nixlore.dev> <530910.patch.e201345dc45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530910#discussion_r3452847829
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -188,6 +188,10 @@ stdenv.mkDerivation (
>        mv $out/share/doc/lua $out/share/doc/lua-${finalAttrs.version}
>      '';
>  
> +    postFixup = lib.optionalString (stdenv.hostPlatform.isLinux && luaversion == "5.5") ''
> +      patchelf --add-rpath "${readline}/lib" "$out/bin/lua"
> +    '';

issue (blocking): skip `patchelf` for static Lua builds

`pkgsStatic.lua5_5` still matches this guard, but `$out/bin/lua` is static there, so this new `patchelf --add-rpath` makes the build fail with `cannot find section '.dynamic'`. I verified base `.#pkgsStatic.lua5_5` builds, while `github:NixOS/nixpkgs/pull/530910/head#pkgsStatic.lua5_5` fails in `fixupPhase`.

```suggestion
    postFixup = lib.optionalString (stdenv.hostPlatform.isLinux && luaversion == "5.5" && !staticOnly) ''
      patchelf --add-rpath "${readline}/lib" "$out/bin/lua"
    '';
```
