From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Thu, 01 Oct 2026 11:18:56 +0000
Message-ID: <542672.rc4154782598@nixpkgs.nixlore.dev>
In-Reply-To: <542672.patch.cd44b4f18828@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev> <542672.patch.cd44b4f18828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#discussion_r4154782598
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
> @@ -102,5 +104,17 @@
> [...]
> +      let
> +        cfg = config.boot.initrd.systemd;
> +      in
> +      lib.mkIf (cfg.enable && cfg.tpm2.enable && cfg.tpm2.pcrosseparator.enable) {
> +        boot.initrd.systemd.additionalUpstreamUnits = [
> +          "systemd-pcrosseparator.service"
> +        ];
> +        boot.initrd.systemd.services.systemd-pcrosseparator.wantedBy = [ "initrd.target" ];

Please move these up to the block above that is already guarded behind systemd initrd and tpm2 being enabled.

Add a separate guard for them, e.g. with `lib.optionals cfg.tpm2.pcrosseparator.enable`
