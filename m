From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sun, 06 Sep 2026 12:30:37 +0000
Message-ID: <550650.rc3943932461@nixpkgs.nixlore.dev>
In-Reply-To: <550650.rc3942942070@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.rc3942942070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3943932461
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

If it's a patch that applies cleanly and it's unreleased and already merged upstream it's usually fine

If it requires an entirely new commit then yeah it'll get rejected
