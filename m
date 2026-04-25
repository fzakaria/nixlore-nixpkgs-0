From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Sat, 25 Apr 2026 02:09:21 +0000
Message-ID: <513120.rc3141133679@nixpkgs.nixlore.dev>
In-Reply-To: <513120@nixpkgs.nixlore.dev>
References: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120#discussion_r3141133679
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chef-cli/update.sh b/pkgs/by-name/ch/chef-cli/update.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +set -euo pipefail
> +
> +# 1. Navigate dynamically to the directory where this script lives
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +# 2. Fetch the latest version from the RubyGems API
> +latestVersion=$(curl -s "https://rubygems.org/api/v1/versions/chef-cli.json" | jq -r '.[0].number')

This doesn't guarantee that the version returned is the latest stable version. It just picks the first one in the list.
