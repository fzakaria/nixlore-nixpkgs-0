From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Sun, 28 Jun 2026 16:25:34 +0000
Message-ID: <506201.rc3488179387@nixpkgs.nixlore.dev>
In-Reply-To: <506201.patch.9dad68592490@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev> <506201.patch.9dad68592490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#discussion_r3488179387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/apply-node-db-config.sh b/nixos/modules/services/misc/tdarr/apply-node-db-config.sh
> @@ -0,0 +1,78 @@
> [...]
> +  if curl -sf --max-time 5 "$server_url/api/v2/status" >/dev/null; then
> +    break
> +  fi
> +  sleep 1
> +done
> +
> +# Wait for node row to appear in NodeJSONDB.
> +for _ in $(seq 1 90); do

If those never came up we just fall through this after 60 or 90 tries.
