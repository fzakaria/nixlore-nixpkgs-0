From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.3 -> 1.35.4, vaultwarden.webvault: 2026.1.0+0 -> 2026.1.1+0
Date: Wed, 25 Feb 2026 02:28:54 +0000
Message-ID: <493483.rc2850481757@nixpkgs.nixlore.dev>
In-Reply-To: <493483.patch.b6a5bcc79226@nixpkgs.nixlore.dev>
References: <493483@nixpkgs.nixlore.dev> <493483.patch.b6a5bcc79226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493483#discussion_r2850481757
X-GitHub-Login: dotlambda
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

Very sad. We can use `rbw` for the time being.
