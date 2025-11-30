From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic-rest-server: make (re)starts more reliable with ReusePort & Freebind
Date: Sun, 30 Nov 2025 11:50:52 +0000
Message-ID: <464932.rc2573608736@nixpkgs.nixlore.dev>
In-Reply-To: <464932.rc2573458674@nixpkgs.nixlore.dev>
References: <464932@nixpkgs.nixlore.dev> <464932.rc2573458674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464932#discussion_r2573608736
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
> +        FreeBind = true;

Upstream systemd thinks we should, as quoted in the commit message.
I believe we should generally follow such recommendations except for cases where there's a very clear reason not do.

Not setting FreeBind means that you need custom After clauses, depending on your specific interfaces name, just to get a generic server to start reliably.

Note, that even without that option you have no guarantee that the IP is meaningful/routable yet, juste because the interface is up.
