From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Fri, 10 Apr 2026 19:09:38 +0000
Message-ID: <501068.rc3066257437@nixpkgs.nixlore.dev>
In-Reply-To: <501068.patch.3d8dd0a6cdc2@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev> <501068.patch.3d8dd0a6cdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#discussion_r3066257437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rizu/update.sh b/pkgs/by-name/ri/rizu/update.sh
> @@ -0,0 +1,33 @@
> [...]
> +  exit 0
> +fi
> +
> +auth_header=()
> +if [[ -n "${GITHUB_TOKEN:-}" ]]; then
> +  auth_header=(-H "Authorization: Bearer $GITHUB_TOKEN")
> +fi
> +raw_date=$(curl -s "${auth_header[@]}" "https://api.github.com/repos/semyon422/rizu/commits/$rev" | jq -r '.commit.committer.date')

```suggestion
raw_date=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/semyon422/rizu/commits/$rev" | jq -r '.commit.committer.date')
```
