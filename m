From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Sun, 06 Dec 2026 02:04:15 +0000
Message-ID: <597441.rc4814574041@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4806264564@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4806264564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4814574041
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1283,55 +1299,73 @@ in
> [...]
> +              script = ''
> +                ${lib.optionalString cfg.defaults.enableDebugLogs "set -x"}
> +                set -euo pipefail
> +                # Migrate the account directory, if it exists.
> +                if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
> +                  printf 'Y\n' | lego migrate --account-only --path .
> +                fi
> +                if lego accounts list --path . | grep -F "No accounts were found"; then

Well actually, printing "No accounts were found" as a side effect is nice debug info in the logs. I would keep it as-is personally.
