From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 19:22:12 +0000
Message-ID: <556710.rc3875118102@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3874143437@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3874143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3875118102
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -413,10 +413,17 @@ in
> [...]
> +
> +    systemd.sockets.fail2ban = {
> +      wantedBy = [
> +        "sockets.target"
> +        "fail2ban.service"
> +      ];
> +      listenStreams = [
> +        ""

I wish there was a proper section about this in the NixOS manual. But apart from that, I'm not entirely sure if there's anything actionable here to avoid the `mkAfter` gotcha. I'll just mark the issue as resolved for now, please unresolve if you have a suggestion :)
