From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Tue, 20 Jan 2026 11:37:08 +0000
Message-ID: <481855.rc2707977221@nixpkgs.nixlore.dev>
In-Reply-To: <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev> <481855.patch.8cdd050539f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#discussion_r2707977221
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh b/pkgs/by-name/sy/systemd-verify-units-hook/hook.sh
> @@ -0,0 +1,165 @@
> [...]
> +# shellcheck shell=bash
> +
> +systemdVerifyUnitsHook() {
> +    runHook preSystemdVerifyUnits
> +    printf "Executing systemdVerifyUnitsPhase\n"
> +
> +    shopt -s nullglob
> +    unitsToCheck=()

both `declare` and `local` makes it local to the current scope, but `declare` will also be valid if copy-pasted outside the function
```suggestion
    declare -a unitsToCheck=()
```

please apply to all array declarations
