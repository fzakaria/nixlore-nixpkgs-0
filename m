From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dawarich: use systemd socket activation for the web service
Date: Sun, 22 Nov 2026 21:56:18 +0000
Message-ID: <583807.rc4660213865@nixpkgs.nixlore.dev>
In-Reply-To: <583807.rc4659970656@nixpkgs.nixlore.dev>
References: <583807@nixpkgs.nixlore.dev> <583807.rc4659970656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583807#discussion_r4660213865
X-GitHub-Login: diogotcorreia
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

Hmm, we'd need a separate option for that too. Given we have a unix socket now and that's the default, I'm guessing if someone is using the port they might actually want to expose it. Also, there's a firewall by default too.

Definitely something we can fix for next release, but I think this is acceptable given it was the behaviour before too.

Thanks for looking at this anyway, I appreciate it!
