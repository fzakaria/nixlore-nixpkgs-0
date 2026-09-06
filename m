From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sun, 06 Sep 2026 21:43:47 +0000
Message-ID: <550650.rc3945358065@nixpkgs.nixlore.dev>
In-Reply-To: <550650.rc3942942070@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.rc3942942070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3945358065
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

Merging this one, would be good to fix it when libp11 bumps. Thank you!
