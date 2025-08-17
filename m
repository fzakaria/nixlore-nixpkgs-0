From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sun, 17 Aug 2025 17:29:32 +0000
Message-ID: <432035.rc2280959635@nixpkgs.nixlore.dev>
In-Reply-To: <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2280959635
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/update.sh b/pkgs/by-name/cu/cursor-cli/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +# Check if release matches the pattern YYYY.MM.DD-{commithash}
> +if [[ "$release" =~ ^[0-9]{4}\.[0-9]{2}\.[0-9]{2}-[a-f0-9]+$ ]]; then
> +  timestamp=$(echo "$release" | cut -d"-" -f1 | tr "." "-")
> +  version="0-unstable-$timestamp"
> +else
> +  version="$release"
> +fi
> +

```suggestion
  latestVersion="0-unstable-$timestamp"
else
  latestVersion="$release"
fi

currentVersion=$(nix eval --raw -f . cursor-cli.version)

echo "latest  version: $latestVersion"
echo "current version: $currentVersion"

if [[ "$latestVersion" == "$currentVersion" ]]; then
  echo "package is up-to-date"
  exit 0
fi
```
should check if updates are needed first before pre-fetching
