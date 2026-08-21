From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 07:50:53 +0000
Message-ID: <539937.rc3828402708@nixpkgs.nixlore.dev>
In-Reply-To: <539937.patch.3295138139f4@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.patch.3295138139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3828402708
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -176,6 +176,8 @@ optionals noSysDirs (
>    is13 && langAda && stdenv.targetPlatform.isDarwin
>  ) ./13/gnat13-aarch64-darwin-trampoline.patch
>  
> +++ optional langAda ./gnat-darwin-trampoline.patch

Maybe also set this conditional on `targetPlatform.isDarwin`, as we don't apply the Iains patches on other systems, which this patch relies on.
