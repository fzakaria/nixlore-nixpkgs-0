From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Mon, 28 Sep 2026 09:06:21 +0000
Message-ID: <567454.rc4120349143@nixpkgs.nixlore.dev>
In-Reply-To: <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.patch.87d643251ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4120349143
X-GitHub-Login: me-and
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

I'm not a fan of this name change, although if it's a change to match upstream it's probably fine. I'd like a comment explaining _why_ it's named like this, though, so the next person to look at this code and get confused by the redundant "service" will know why it's there.
