From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Fri, 02 Oct 2026 03:22:31 +0000
Message-ID: <567454.rc4162594115@nixpkgs.nixlore.dev>
In-Reply-To: <567454.rc4120349143@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.rc4120349143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4162594115
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -83,10 +83,16 @@
>  
>        networking.firewall.checkReversePath = lib.mkIf cfg.tunMode (lib.mkDefault "loose");
>  
> -      systemd.services.clash-verge = lib.mkIf cfg.serviceMode {
> +      systemd.services.clash-verge-service = lib.mkIf cfg.serviceMode {

This matches upstream’s unit name. The Linux installer creates `${SERVICE_SLUG}.service`, resulting in clash-verge-service.service. https://github.com/clash-verge-rev/clash-verge-service-ipc/blob/f4fdade4bbdb9a0007341651d96a3921286c2a8d/src/channel.rs#L14
