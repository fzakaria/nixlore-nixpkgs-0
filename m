From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at 0.0.328
Date: Fri, 26 Sep 2025 07:18:51 +0000
Message-ID: <446186.rc2381132612@nixpkgs.nixlore.dev>
In-Reply-To: <446186@nixpkgs.nixlore.dev>
References: <446186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446186#discussion_r2381132612
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot-cli/update.sh b/pkgs/by-name/gh/gh-copilot-cli/update.sh
> @@ -0,0 +1,15 @@
> [...]
> +
> +set -euo pipefail
> +
> +version=$(npm view @github/copilot version)
> +
> +# Generate updated lock file
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +npm i --package-lock-only @github/copilot@"$version"

you can update lockfile with `nix-update gh-copilot-cli --generate-lockfile`
