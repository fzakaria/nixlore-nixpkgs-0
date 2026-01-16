From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] e-imzo: fix missing libudev & system on boot error message
Date: Fri, 16 Jan 2026 17:06:33 +0000
Message-ID: <478414.rc2699299438@nixpkgs.nixlore.dev>
In-Reply-To: <478414.patch.d63373619dfa@nixpkgs.nixlore.dev>
References: <478414@nixpkgs.nixlore.dev> <478414.patch.d63373619dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478414#discussion_r2699299438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -38,6 +38,13 @@ in
> [...]
>          RestartSec = 1;
> +        ExecStartPre = [
> +          (pkgs.writeShellScript "e-imzo-check-port-availability" ''
> +            until [ -z "$(${pkgs.iproute2}/bin/ss -tuln | grep -E ':(64646|64443)\>')" ]; do
> +              sleep 1
> +            done
> +          '')
> +        ];

This is extremely hacky. Those are random high ports any other application could use. The program must handle this.
