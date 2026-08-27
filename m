From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 12:15:19 +0000
Message-ID: <556710.rc3871585424@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3863229979@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3863229979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3871585424
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -413,10 +414,23 @@ in
> [...]
> +      ];
> +      listenStreams = [
> +        ""
> +        cfg.daemonSettings.Definition.socket
> +      ];
> +      socketConfig = {
> +        SocketGroup = "fail2ban";
> +        SocketMode = "0660";

Considering that there are no dedicated socket options yet, I think the Wiki would be the best place.
