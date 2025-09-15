From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code-bin: init at 0.0.12
Date: Mon, 15 Sep 2025 10:44:46 +0000
Message-ID: <442843.rc2348589749@nixpkgs.nixlore.dev>
In-Reply-To: <442843.patch.8c8f0db754bf@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev> <442843.patch.8c8f0db754bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843#discussion_r2348589749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code-bin/update.sh b/pkgs/by-name/qw/qwen-code-bin/update.sh
> @@ -0,0 +1,31 @@
> [...]
> +GITHUB_REPO="QwenLM/qwen-code"
> +ASSET_NAME="gemini.js"
> +REV_PREFIX="v"
> +
> +CURRENT_VER=$(grep -oP 'version = "\K[^"]+' "${NIX_FILE}" || { echo "Error: Failed to extract version" >&2; exit 1; })
> +
> +API_URL="https://api.github.com/repos/${GITHUB_REPO}/releases/latest"
> +RELEASE_JSON=$(curl --fail -s "${API_URL}" || { echo "Error: Failed to fetch GitHub release info" >&2; exit 1; })

This must optionally take a GITHUB_TOKEN env to avoid rate limits. Please see other update scripts for examples.
