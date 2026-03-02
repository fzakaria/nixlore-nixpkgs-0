From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.41.90 -> 0.43.110
Date: Mon, 02 Mar 2026 18:46:39 +0000
Message-ID: <495030.rc2874081567@nixpkgs.nixlore.dev>
In-Reply-To: <495030.rc2873962931@nixpkgs.nixlore.dev>
References: <495030@nixpkgs.nixlore.dev> <495030.rc2873962931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495030#discussion_r2874081567
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/update.sh b/pkgs/development/tools/infisical/update.sh
> @@ -3,13 +3,8 @@
> [...]
> -RELEASE_NAME=$(curl -s https://api.github.com/repos/infisical/infisical/releases \
> -  | jq -r 'sort_by(.created_at) | reverse |
> -           (map
> -             (select ((.prerelease == false) and (.draft == false) and (.name | contains("infisical-cli")))) |
> -             first
> -           ) | .name')
> -VERSION=$(echo "$RELEASE_NAME" | sed -E 's/^infisical-cli\/v//')
> +RELEASE_NAME=$(curl -s https://api.github.com/repos/Infisical/cli/releases/latest | jq -r '.tag_name')

The `prerelease` and `.draft` filters are redundant here. According to the [GitHub Docs](https://docs.github.com/en/rest/releases/releases?apiVersion=2022-11-28#get-the-latest-release), the `/releases/latest` endpoint is defined to return only the *latest full release* — prereleases and drafts are excluded by the API itself. Keeping those filters would imply the endpoint can return them, which it cannot.
