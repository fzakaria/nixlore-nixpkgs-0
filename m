From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Mon, 28 Sep 2026 18:12:48 +0000
Message-ID: <542672.rc4125533344@nixpkgs.nixlore.dev>
In-Reply-To: <542672.rc4124272884@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev> <542672.rc4124272884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#discussion_r4125533344
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
> @@ -102,5 +104,17 @@
>          boot.initrd.systemd.storePaths = [ "${cfg.package}/lib/systemd/systemd-pcrextend" ];
>        }
>      )
> +    (
> +      let
> +        cfg = config.boot.initrd.systemd;
> +      in
> +      lib.mkIf (cfg.enable && cfg.tpm2.enable && cfg.tpm2.pcrosseparator.enable) {

Oh, we might need to look into how to handle that — this was just an “on the phone” thought.
