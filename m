From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 17:53:34 +0000
Message-ID: <428972.rc2237453312@nixpkgs.nixlore.dev>
In-Reply-To: <428972.rc2237377732@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.rc2237377732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2237453312
X-GitHub-Login: ElvishJerricco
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

Yes, the conflict directive is basically redundant and not accomplishing anything, since `autovt@tty1.service` is disabled. It's mainly there as a matter of spiritual correctness :P Ideally, in the future, we'd fix `switch-to-configuration` so we don't *have to* disable `autovt@tty1.service` and the conflict directive does the work we need on its own.
