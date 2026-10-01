From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Thu, 01 Oct 2026 08:02:10 +0000
Message-ID: <567454.rc4153147469@nixpkgs.nixlore.dev>
In-Reply-To: <567454.rc4120349143@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev> <567454.rc4120349143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#discussion_r4153147469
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

I don't think that's true. To have an `@`, the symbol would need to be included in the name given in the Nix attribute. The full name per this PR would be `clash-verge-service.service`. In any case, the point stands: there's a redundant repetition of the "service" word, and I'm okay with doing that to match upstream behaviour, but I'd like a comment explaining that's the motivation.
