From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:14:35 +0000
Message-ID: <553326.rc3792195224@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792195224
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -67,59 +62,11 @@ let
> [...]
> -      mkdir -p $out/lib
> -      cp libdbusmenu-glib/.libs/libdbusmenu-glib.a $out/lib
> -
> -      runHook postInstall
> -    '';
> +  # Use the libdbm version in our src.
> +  libdbm = jetbrains-libdbm.overrideAttrs (finalAttrs: {
> +    inherit src version;

Strictly speaking, this violates the "no internal use of `overrideAttrs`" [policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs).

However, I personally think it's a reasonable exception to the rule:
- The overrider and overridden packages are both maintained by the same team (`teams.jetbrains`)
- `src` and `version` are standard attrs, unlikely to be changed in libdbm
- Adding `src` and `version` to libdbm's callPackage-parameters just to avoid overrideAttrs would be excessive, IMO

(no action needed, IMO)
