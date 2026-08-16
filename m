From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalafmt: rework update script, misc cleanups
Date: Sun, 16 Aug 2026 07:51:59 +0000
Message-ID: <552790.rc3791269288@nixpkgs.nixlore.dev>
In-Reply-To: <552790.patch.77a5f65e390f@nixpkgs.nixlore.dev>
References: <552790@nixpkgs.nixlore.dev> <552790.patch.77a5f65e390f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552790#discussion_r3791269288
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalafmt/update.nix b/pkgs/by-name/sc/scalafmt/update.nix
> @@ -0,0 +1,127 @@
> [...]
> +    fi
> +
> +    auth=()
> +    if [[ -n "''${GITHUB_TOKEN:-}" ]]; then
> +      auth=(--header "Authorization: Bearer $GITHUB_TOKEN")
> +    fi
> +
> +    release=$(curl --silent --fail "''${auth[@]}" \

```suggestion
    release=$(curl --silent --show-error --fail "''${auth[@]}" \
```
