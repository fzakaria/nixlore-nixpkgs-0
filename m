From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.41.90 -> 0.43.110
Date: Mon, 02 Mar 2026 18:17:22 +0000
Message-ID: <495030.rc2873962931@nixpkgs.nixlore.dev>
In-Reply-To: <495030.patch.3e5af3a758fc@nixpkgs.nixlore.dev>
References: <495030@nixpkgs.nixlore.dev> <495030.patch.3e5af3a758fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495030#discussion_r2873962931
X-GitHub-Login: hauskens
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

Are we sure removing the `prerelease` and `.draft` filter is a good idea? I just realized we had a different PR https://github.com/NixOS/nixpkgs/pull/470394 fixing the same problem, however it keeps the old filters intact.
