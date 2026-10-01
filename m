From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Thu, 01 Oct 2026 21:24:07 +0000
Message-ID: <556193.rc4160633432@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4057346410@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4057346410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4160633432
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  metal-toolchain =
> +    self."${attrNameOf (
> +      if (stdenvNoCC.targetPlatform ? metalToolchainVer) then
> +        stdenvNoCC.targetPlatform.metalToolchainVer
> +      else
> +        "32023.883"
> +    )}";

Yes, multiple versions of Xcode can be downloading the same Metal toolchain version.
