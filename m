From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Fri, 08 May 2026 15:32:40 +0000
Message-ID: <517991.rc3209682741@nixpkgs.nixlore.dev>
In-Reply-To: <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.patch.a7be344fe775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3209682741
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
> @@ -0,0 +1,168 @@
> [...]
> +            // lib.optionalAttrs (lib.elem "TPM1.X" cfg.backends) {
> +              zfs-tpm1x-load-key = "${lib.getBin cfg.package}/bin/zfs-tpm1x-load-key";
> +            };
> +            systemd.storePaths =
> +              lib.optional (lib.elem "TPM2" cfg.backends) pkgs.tpm2-tss
> +              ++ lib.optional (lib.elem "TPM1.X" cfg.backends) pkgs.trousers;
> +          })
> +          (lib.mkIf (!config.boot.initrd.systemd.enable) {

tbh, scripted stage 1is deprecated. Just don't implement it.
