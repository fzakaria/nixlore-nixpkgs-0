From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic-rest-server: make (re)starts more reliable with ReusePort & Freebind
Date: Sun, 30 Nov 2025 06:24:47 +0000
Message-ID: <464932.rc2573458797@nixpkgs.nixlore.dev>
In-Reply-To: <464932.patch.f02f30a02179@nixpkgs.nixlore.dev>
References: <464932@nixpkgs.nixlore.dev> <464932.patch.f02f30a02179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464932#discussion_r2573458797
X-GitHub-Login: dotlambda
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

How does this help with restarts? If old service is dead the port is free again.
