From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 07:45:41 +0000
Message-ID: <539937.rc3828365867@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3734749246@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3734749246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3828365867
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
> @@ -11,16 +11,29 @@
> [...]
> +    '';
>  
> -stdenv.mkDerivation {
> +    meta = {
> +      description = "GPRbuild compiler knowledge base";
> +      homepage = "https://github.com/AdaCore/gprconfig_kb";
> +    };
> +  });

`applyPatches` might be more appropriate to be used, if you are adding patches. Would also be good if you could pass this through, so it can be shared with `gpr2` if needed.
