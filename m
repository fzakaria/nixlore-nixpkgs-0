From: "Necior" <Necior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior3: 3.4.2 -> 3.5.0
Date: Mon, 17 Aug 2026 20:33:18 +0000
Message-ID: <553645.rc3798603657@nixpkgs.nixlore.dev>
In-Reply-To: <553645.patch.75dd11656807@nixpkgs.nixlore.dev>
References: <553645@nixpkgs.nixlore.dev> <553645.patch.75dd11656807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553645#discussion_r3798603657
X-GitHub-Login: Necior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskchampion-sync-server.nix b/nixos/tests/taskchampion-sync-server.nix
> @@ -42,6 +42,12 @@
>  
>        # Useful for debugging
>        client.copy_from_machine("/root/.task", "client")
> -      server.copy_from_machine("${cfg.dataDir}", "server")
> +      server.copy_from_machine(
> +          # Ever since DynamicUser defaults to true
> +          # (95fc26d18a19207b20acfee182db120efc36d1d3), dataDir is a symlink

Nit: can we have a link here, instead of just the hash, like other comments in this PR?
