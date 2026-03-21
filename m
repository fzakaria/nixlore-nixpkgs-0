From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:34:58 +0000
Message-ID: <491912.rc2969949728@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.7396644aee51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969949728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xwiki.nix b/nixos/tests/xwiki.nix
> @@ -0,0 +1,51 @@
> [...]
> +        curl -sS --connect-timeout 5 --max-time 60 -D /tmp/xwiki-redirect-headers.txt -o /tmp/xwiki-redirect-body.html http://localhost:8080/bin/view/Main/ || true
> +        code="$(awk 'toupper($1) ~ /^HTTP\\// { c=$2 } END { print c }' /tmp/xwiki-redirect-headers.txt)"
> +        location="$(awk 'BEGIN { IGNORECASE = 1 } /^Location:/ { sub(/^Location:[[:space:]]*/, ""); print; exit }' /tmp/xwiki-redirect-headers.txt)"
> +        echo "attempt=$i code=$code location=$location"
> +        if [ "$code" != "202" ] || [ -n "$location" ]; then
> +          break
> +        fi
> +        sleep 2

Please use the nixos test retry logic for retrying
