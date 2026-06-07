From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Sun, 07 Jun 2026 15:38:54 +0000
Message-ID: <527053.rc3369616475@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3369616475
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
> @@ -1,60 +1,28 @@
> [...]
> -    --ignore-same-version \
> -    --source-key="sources.$system" \
> -    --system="$system"
> +for system in \
> +    x86_64-linux \
> +    aarch64-linux \
> +    x86_64-darwin \
> +    aarch64-darwin; do

```suggestion
for system in "${systems[@]}"; do
```
