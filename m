From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Sat, 13 Sep 2025 19:30:37 +0000
Message-ID: <432756.rc2346914030@nixpkgs.nixlore.dev>
In-Reply-To: <432756.rc2346319939@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev> <432756.rc2346319939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#discussion_r2346914030
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/paretosecurity.nix b/nixos/modules/services/security/paretosecurity.nix
> @@ -38,9 +57,64 @@ in
> [...]
> +            RemainAfterExit = true;
> +            User = username;
> +            StateDirectory = "paretosecurity/${username}";
> +
> +            ExecStart = pkgs.writeShellScript "paretosecurity-link-${username}" ''
> +              set -euo pipefail
> +
> +              INVITE_ID="${userConfig.inviteId}"

It's not terribly sensitive, no.
