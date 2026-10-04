From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sun, 04 Oct 2026 16:07:22 +0000
Message-ID: <556193.rc4178373883@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4160610154@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4160610154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4178373883
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    version = "32023.883";
> +    sha256 = "sha256-7/nR1TOnc3PtQxdjrL+3Trd29sHBhtwCyGkm1ao2IA4=";
> +  };
> +
> +  metal-toolchain =
> +    self."${attrNameOf (
> +      if (stdenvNoCC.targetPlatform ? metalToolchainVer) then
> +        stdenvNoCC.targetPlatform.metalToolchainVer

It is the same for `darwin.xcode`, `xcodeVer` is not defined anywhere else:

https://github.com/NixOS/nixpkgs/blob/2f45e44cc987ef65a0fad53b519c2052e2f97fe8/pkgs/os-specific/darwin/xcode/default.nix#L142

It might be useful for the user to be able to pin their "default" version?

https://github.com/NixOS/nixpkgs/blob/2f45e44cc987ef65a0fad53b519c2052e2f97fe8/lib/systems/examples.nix#L294-L311
