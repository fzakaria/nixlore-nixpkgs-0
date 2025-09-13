From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Sat, 13 Sep 2025 10:15:24 +0000
Message-ID: <432756.rc2346319939@nixpkgs.nixlore.dev>
In-Reply-To: <432756.patch.93403bdacd38@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev> <432756.patch.93403bdacd38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#discussion_r2346319939
X-GitHub-Login: urbas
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

Could it be that the `inviteId` is something that one wouldn't want to be exposed in the nix expression or the nix store? If not, feel free to ignore this comment. However, if the `inviteId` is a relatively sensitive piece of information, then could you add the ability to read the `inviteId` from another source, like a file at a user-provided location, or maybe by invoking a script that fetches the `inviteId`, or something like that?
