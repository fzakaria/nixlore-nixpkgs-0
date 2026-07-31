From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 31 Jul 2026 11:38:25 +0000
Message-ID: <539937.rc3690155939@nixpkgs.nixlore.dev>
In-Reply-To: <539937.patch.91ea81b5436c@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.patch.91ea81b5436c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3690155939
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -11,16 +11,29 @@
> [...]
> -stdenv.mkDerivation {
> +    meta = {
> +      description = "GPRbuild compiler knowledge base";
> +      homepage = "https://github.com/AdaCore/gprconfig_kb";
> +    };
> +  });
> +in
> +stdenv.mkDerivation (finalAttrs: rec {

If we're adding `finalAttrs` here, I'd like to remove the `rec`. `finalAttrs` is, I believe, the preferred style, but we definitely only need one or the other.
