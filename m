From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Fri, 14 Aug 2026 18:51:24 +0000
Message-ID: <524225.rc3786394992@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786394992
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +#!nix-shell -i bash -p curl jq yq-go nix coreutils cacert
> +
> +set -euo pipefail
> +
> +DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
> +SOURCE_JSON="$DIR/sources.json"
> +
> +MANIFEST_BASE_URL="https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest"

https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest/latest-x64-linux.yml returns two entries under `files:`
```yml
    version: 2.8.1
    files:
      - url: https://storage.googleapis.com/antigravity-public/antigravity-hub/2.8.1-6512087774658560/linux-x64/Antigravity.AppImage
      - url: https://storage.googleapis.com/antigravity-public/antigravity-hub/2.8.1-6512087774658560/linux-x64/Antigravity.deb
```

---

Next: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786396595
