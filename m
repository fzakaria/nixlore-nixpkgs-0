From: "Plopmenz" <Plopmenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/tpm2/pcrextend: add pcrosseperator
Date: Mon, 28 Sep 2026 19:45:57 +0000
Message-ID: <542672.rc4126355296@nixpkgs.nixlore.dev>
In-Reply-To: <542672.rc4124272884@nixpkgs.nixlore.dev>
References: <542672@nixpkgs.nixlore.dev> <542672.rc4124272884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542672#discussion_r4126355296
X-GitHub-Login: Plopmenz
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

Seems like I was too hasty to accept your suggestion indeed. It's correct that pcrosseperator is recommended to be used by systemd for software tpm2 (swtpm), but actually looking into it more, all of the the boot.initrd.systemd.tpm2.enable services should work (and you probably want) with software tpm2 as well.

So I've added back the tpm2.enable condition as I think that more aligns with expectation (I cannot come up with any use case where you'd want tpm2.enable to be false and tpm2.pcrosseparator.enable to be true). tpm2.enable will act as top level switch (which it does for pcrphases as well), enabling the common modules that are desired by anyone using tpm2.
