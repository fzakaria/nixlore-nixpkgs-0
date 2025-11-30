From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic-rest-server: make (re)starts more reliable with ReusePort & Freebind
Date: Sun, 30 Nov 2025 11:56:27 +0000
Message-ID: <464932.rc2573611433@nixpkgs.nixlore.dev>
In-Reply-To: <464932.rc2573458797@nixpkgs.nixlore.dev>
References: <464932@nixpkgs.nixlore.dev> <464932.rc2573458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464932#discussion_r2573611433
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -134,6 +134,10 @@ in
>      systemd.sockets.restic-rest-server = {
>        listenStreams = [ cfg.listenAddress ];
>        wantedBy = [ "sockets.target" ];
> +      socketConfig = {
> +        ReusePort = true;

I don't think that's accurate for sockets used by TCP servers. My motivation for this PR was that restic-rest-servers restart during a switch fails reliably for the first time on my machines. 

This makes sense as the socket is supposedly still in TIME_WAIT state, even after the process shutdown.
