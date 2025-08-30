From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildArmTrustedFirmware: use lib.extendMkDerivation
Date: Sat, 30 Aug 2025 13:19:59 +0000
Message-ID: <437813.rc2311938969@nixpkgs.nixlore.dev>
In-Reply-To: <437813.rc2306716291@nixpkgs.nixlore.dev>
References: <437813@nixpkgs.nixlore.dev> <437813.rc2306716291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437813#discussion_r2311938969
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix b/pkgs/misc/arm-trusted-firmware/build-arm-trusted-firmware.nix
> @@ -0,0 +1,128 @@
> [...]
> +  # hdcp.bin will be deleted before building.
> +  unfreeIncludeHDCPBlob ? true,
> +}:
> +
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +
> +  excludeDrvArgNames = [ "extraMeta" ];

Because on `master`, only `extraMeta` is excluded (see https://github.com/nixos/nixpkgs/blob/4dcad23452ff442ef0c79b29d67b3a19f9414d6e/pkgs/misc/arm-trusted-firmware/default.nix#L117)
