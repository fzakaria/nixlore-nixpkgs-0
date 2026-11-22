From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dawarich: use systemd socket activation for the web service
Date: Sun, 22 Nov 2026 20:52:01 +0000
Message-ID: <583807.rc4659970656@nixpkgs.nixlore.dev>
In-Reply-To: <583807.patch.1cf735ba0a75@nixpkgs.nixlore.dev>
References: <583807@nixpkgs.nixlore.dev> <583807.patch.1cf735ba0a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583807#discussion_r4659970656
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -603,22 +631,56 @@ in
> [...]
>  
> +        systemd.sockets.dawarich-web = {
> +          description = "Dawarich web socket";
> +          wantedBy = [ "sockets.target" ];
> +          listenStreams =
> +            lib.optional (cfg.unixSocket != null) cfg.unixSocket
> +            # Same address `rails server` binds to in production
> +            ++ lib.optional (cfg.webPort != null) "0.0.0.0:${toString cfg.webPort}";

Why `0.0.0.0` here? Wouldn't localhost be enough if I configure a reverse proxy? Even if `rails server` defaults to that in production, we should still try to limit exposure by default and offer a way to configure the bound host.
I'm a bit weary about adding something that opens a port externally by default.
