From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:48:41 +0000
Message-ID: <510274.rc3740200921@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740200921
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +
> +set -ex
> +
> +SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
> +
> +curl_github() {
> +  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
> +}

The quotes inside `${GITHUB_TOKEN:+...}` are processed by bash, so this expands to one argument with literal quote characters rather than two. curl treats it as a URL and never authenticates.
```suggestion
curl_github() {
  local auth=()
  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
    auth=(--user ":$GITHUB_TOKEN")
  fi

  curl --fail --location --silent --show-error "${auth[@]}" "$@"
}
```
