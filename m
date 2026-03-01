From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.3 -> 1.35.4, vaultwarden.webvault: 2026.1.0+0 -> 2026.1.1+0
Date: Sun, 01 Mar 2026 01:28:27 +0000
Message-ID: <493483.rc2868141511@nixpkgs.nixlore.dev>
In-Reply-To: <493483.rc2850481757@nixpkgs.nixlore.dev>
References: <493483@nixpkgs.nixlore.dev> <493483.rc2850481757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493483#discussion_r2868141511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -222,18 +230,20 @@ let
> [...]
>                    server.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner")
>  
> -              with subtest("log in with the cli"):
> -                  key = client.succeed(
> -                      "bw --nointeraction --raw login ${userEmail} ${userPassword}"
> -                  ).strip()
> +              # Upstreams sees offline usage as a new feature...
> +              # https://github.com/bitwarden/clients/issues/18110

I couldn't get the login scripted as it tries to use pinentry uncondtionally.
