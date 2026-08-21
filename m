From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 10:56:27 +0000
Message-ID: <539937.rc3829629227@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3829496910@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3829496910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3829629227
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3434,11 +3434,12 @@ with pkgs;
>            overrideCC gccStdenv gnat-bootstrap14
>          else
>            stdenv;
> -    }
> -  );
> +    };
> +    apple-sdk = apple-sdk_15;

My thoughts were just wrapCCWith but have a // lib.optionalAttrs (stdenv.targetPlatform.isDarwin) surronding the apple-sdk change.
