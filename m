From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intiface-central: 2.6.7 -> 2.6.8-unstable-2025-09-14
Date: Thu, 11 Dec 2025 00:38:58 +0000
Message-ID: <443068.rc2608716198@nixpkgs.nixlore.dev>
In-Reply-To: <443068.patch.cf3eab4fa4ea@nixpkgs.nixlore.dev>
References: <443068@nixpkgs.nixlore.dev> <443068.patch.cf3eab4fa4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443068#discussion_r2608716198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intiface-central/update.sh b/pkgs/by-name/in/intiface-central/update.sh
> @@ -1,14 +1,14 @@
> [...]
>  
>  set -eou pipefail
>  
> -ROOT="$(dirname "$(readlink -f "$0")")"
> +PACKAGE_DIR=$(realpath "$(dirname "$0")")
>  
> -latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/intiface/intiface-central/releases/latest | jq --raw-output .tag_name)
> +latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/intiface/intiface-central/releases/latest | jq --raw-output .tag_name)

There is no point in expanding those short args with the long ones.
