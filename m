From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebridge-config-ui-x: 5.14.0 -> 5.16.0
Date: Tue, 10 Feb 2026 00:52:30 +0000
Message-ID: <485458.rc2785253511@nixpkgs.nixlore.dev>
In-Reply-To: <485458.patch.eab330df351e@nixpkgs.nixlore.dev>
References: <485458@nixpkgs.nixlore.dev> <485458.patch.eab330df351e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485458#discussion_r2785253511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/update.sh b/pkgs/by-name/ho/homebridge-config-ui-x/update.sh
> @@ -0,0 +1,77 @@
> [...]
> +  if [ -z "$new_hash" ]; then
> +    echo "ERROR: Failed to determine new npm deps ui hash"
> +    exit 1
> +  fi
> +  sed -i "s|$old_hash|$new_hash|g" package.nix
> +}
> +
> +LATEST_VERSION=$(curl -fsSL "https://api.github.com/repos/homebridge/homebridge-config-ui-x/releases/latest" \

```suggestion
LATEST_VERSION=$(curl -fsSL ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/homebridge/homebridge-config-ui-x/releases/latest" \
```
