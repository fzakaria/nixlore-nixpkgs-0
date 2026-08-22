From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sat, 22 Aug 2026 12:51:31 +0000
Message-ID: <539937.rc3836070897@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3835930141@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3835930141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3836070897
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -11,15 +11,47 @@
> [...]
> -    name = "gprconfig-kb-${version}-src";
> -    owner = "AdaCore";
> -    repo = "gprconfig_kb";
> -    rev = "v${version}";
> -    sha256 = "09x1njq0i0z7fbwg0mg39r5ghy7369avbqvdycfj67lpmw17gb1r";
> -  };
> -in
> +  gprconfig_kb = stdenv.mkDerivation (finalAttrs: {

> I still believe this can be replaced with a quick `applyPatches` derivation. Is there any reason you aren't here?

I kept the original nixpkgs-gnat.xml as it is and copied it into the source tree at installPhase. If you think converting it as a patch is better, I can change it.
