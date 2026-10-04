From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armv7: enable mediatek and clocks for bpi-r2
Date: Sun, 04 Oct 2026 15:33:37 +0000
Message-ID: <570109.rc4178270253@nixpkgs.nixlore.dev>
In-Reply-To: <570109.patch.fae929af288e@nixpkgs.nixlore.dev>
References: <570109@nixpkgs.nixlore.dev> <570109.patch.fae929af288e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570109#discussion_r4178270253
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -421,6 +421,12 @@ let
>        # Enable SoC interface for MT7915 module, required for MT798X.
>        MT7986_WMAC = whenBetween "5.18" "6.6" yes;
>        MT798X_WMAC = whenAtLeast "6.6" yes;
> +    }
> +    // lib.optionalAttrs (stdenv.hostPlatform.system == "armv7l-linux") {
> +      # MT7623 (BPI-R2): ethernet hidden behind vendor gate; eth/USB3/PCIe clocks live in ethsys/hifsys
> +      NET_VENDOR_MEDIATEK = yes;

This should probably go to toplevel unless there's a good reason for it to only be armv7l?
