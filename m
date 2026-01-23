From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Fri, 23 Jan 2026 06:30:05 +0000
Message-ID: <481855.rc2719790349@nixpkgs.nixlore.dev>
In-Reply-To: <481855.rc2707974354@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.rc2707974354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r2719790349
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,165 @@
> [...]
> +
> +# shellcheck shell=bash
> +
> +systemdVerifyUnitsHook() {
> +    runHook preSystemdVerifyUnits
> +    printf "Executing systemdVerifyUnitsPhase\n"
> +
> +    shopt -s nullglob

I moved this into a subshell, and read out `\0`-split lines with `readarray`. That should keep the state of the option, right?
