From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Mon, 15 Jun 2026 17:43:52 +0000
Message-ID: <491229.rc3415421176@nixpkgs.nixlore.dev>
In-Reply-To: <491229.rc3415273070@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.rc3415273070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3415421176
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/update-inlang-plugins.sh b/pkgs/by-name/ba/backrest/update-inlang-plugins.sh
> @@ -0,0 +1,63 @@
> [...]
> +OWNER=$(echo "$METADATA" | jq -r .owner)
> +REPO=$(echo "$METADATA" | jq -r .repo)
> +REV=$(echo "$METADATA" | jq -r .rev)
> +
> +SETTINGS_URL="https://raw.githubusercontent.com/$OWNER/$REPO/$REV/webui/project.inlang/settings.json"
> +echo "Fetching inlang settings from $SETTINGS_URL" >&2
> +
> +MODULES=$(curl -s "$SETTINGS_URL" | jq -r '.modules[]')

Even, the request with semver `https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4.3.0/dist/index.js` for eg. is not reproducible? I think it should be.
