From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 17:28:57 +0000
Message-ID: <428972.rc2237377732@nixpkgs.nixlore.dev>
In-Reply-To: <428972.patch.431a97618296@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.patch.431a97618296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2237377732
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -267,12 +267,22 @@ in
> [...]
>        after = [
>          "acpid.service"
>          "systemd-logind.service"
>          "systemd-user-sessions.service"
> +        "autovt@tty1.service"
> +      ];
> +      conflicts = [
> +        "autovt@tty1.service"

I'm not completely sure I follow why this was added here, given that this service is supposed to be disabled, and the commit message specifically talks about how the conflict will take down the display manager on switching configuration?
