From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Sun, 06 Sep 2026 11:53:41 +0000
Message-ID: <550650.rc3943850524@nixpkgs.nixlore.dev>
In-Reply-To: <550650.rc3942942070@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.rc3942942070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3943850524
X-GitHub-Login: rudenkornk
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

I am not forgetting this, since I need that patch to finally make all this work :)
I was planning to make a PR as soon as libp11 with a fix is released.

I can make a separate PR now, but I just thought it would be rejected since that would be an unreleased version.
