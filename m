From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.41.90 -> 0.43.110
Date: Wed, 29 Apr 2026 00:21:25 +0000
Message-ID: <495030.rc3157964269@nixpkgs.nixlore.dev>
In-Reply-To: <495030.patch.3e5af3a758fc@nixpkgs.nixlore.dev>
References: <495030@nixpkgs.nixlore.dev> <495030.patch.3e5af3a758fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495030#discussion_r3157964269
X-GitHub-Login: SuperSandro2000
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

```suggestion
RELEASE_NAME=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/Infisical/cli/releases/latest | jq -r '.tag_name')
```
