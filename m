From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Mon, 28 Sep 2026 15:54:44 +0000
Message-ID: <542672.rc4124272884@nixpkgs.nixlore.dev>
In-Reply-To: <542672.patch.cd44b4f18828@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev> <542672.patch.cd44b4f18828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#discussion_r4124272884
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

I believe that the separator can be used to setup a swtpm instance — I’m not sure how NixOS could handle that but it might mean the tpm2.enable check is wrong.
