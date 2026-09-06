From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sun, 06 Sep 2026 04:37:02 +0000
Message-ID: <550650.rc3942942070@nixpkgs.nixlore.dev>
In-Reply-To: <550650.patch.a2ed9f773da2@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.patch.a2ed9f773da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3942942070
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -298,6 +301,261 @@ let
> [...]
> +              enable = lib.mkOverride 9 true;
> +              driver = "nl80211";
> +              pkcs11 = {
> +                enable = true;
> +                package = pkgs.libp11.overrideAttrs {
> +                  # TODO: Remove this override once a libp11 release includes the fix for
> +                  # https://github.com/OpenSC/libp11/issues/672
> +                  version = "0.4.21-unstable-2026-08-19";

FWIW if it applies cleanly to our libp11 we should just cherry pick the patch ourselves. I can foresee us forgetting to change this with a libp11 update.
