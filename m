From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 19:08:40 +0000
Message-ID: <556710.rc3875022530@nixpkgs.nixlore.dev>
In-Reply-To: <556710.rc3874143437@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.rc3874143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3875022530
X-GitHub-Login: bartoostveen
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

> anything we specify here will end up in a .override file.
> (...)
> This is a relatively common pattern around in the modules, especially for overriding ExecStart

I knew that part, just did not know there is already a socket unit present in the package. Just asked to be sure :)
