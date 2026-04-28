From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Tue, 28 Apr 2026 23:03:52 +0000
Message-ID: <510691.rc3157724783@nixpkgs.nixlore.dev>
In-Reply-To: <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3157724783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
> @@ -0,0 +1,188 @@
> [...]
> +      -H "Accept: application/vnd.github+json" \
> +      -H "Authorization: Bearer ${GITHUB_TOKEN}" \
> +      "$url"
> +  else
> +    curl --fail --silent --show-error \
> +      -H "Accept: application/vnd.github+json" \
> +      "$url"
> +  fi

```suggestion
  curl --fail --silent --show-error \
    -H "Accept: application/vnd.github+json" \
    ${GITHUB_TOKEN:+" -H \"Authorization: Bearer ${GITHUB_TOKEN}\""} \
    "$url"
```
