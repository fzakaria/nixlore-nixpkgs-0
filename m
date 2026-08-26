From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: use zstd distribution and bump to 2.1.251
Date: Wed, 26 Aug 2026 17:25:21 +0000
Message-ID: <556673.rc3865133570@nixpkgs.nixlore.dev>
In-Reply-To: <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
References: <556673@nixpkgs.nixlore.dev> <556673.patch.a96171f71f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556673#discussion_r3865133570
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
> @@ -9,4 +9,4 @@ BASE_URL="https://downloads.claude.ai/claude-code-releases"
>  
>  VERSION="${1:-$(curl -fsSL "$BASE_URL/latest")}"
>  
> -curl -fsSL "$BASE_URL/$VERSION/manifest.json" --output manifest.json
> +curl -fsSL "$BASE_URL/$VERSION/manifest.zst.json" --output manifest.json

```suggestion
curl -fsSL "$BASE_URL/$VERSION/manifest.json" --output manifest.json
curl -fsSL "$BASE_URL/$VERSION/manifest.zst.json" --output manifest.zst.json
```
We need to save both (1) manifest.json AND (2) manifest.zst.json, because (1) tells us what should actually come out of the zst and (2) is necessary now, too
