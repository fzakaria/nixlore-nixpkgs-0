From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:07:44 +0000
Message-ID: <524225.rc3974826671@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3786396595@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3786396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3974826671
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +    fi
> +
> +    local ver
> +    ver=$(echo "$yaml_data" | yq '. | .version')
> +    local url
> +    url=$(echo "$yaml_data" | yq '.files[] | select(.url == "https://*") | .url')
> +    local exec_id
> +    exec_id=$(echo "$url" | sed -E 's|.*/[0-9.]+-([0-9]+)/.*|\1|')

Fixed as part of the rewrite; the build ID is now taken from the single URL with cut, no sed.
