From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Mon, 26 Oct 2026 18:13:54 +0000
Message-ID: <575985.rc4380830617@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4380830617
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
> @@ -0,0 +1,69 @@
> [...]
> +
> +  # turns the various platform hashes into a big JSON object: { "linux-x64": "123...", "linux-arm64": "ABC..." }
> +  # stolen from: https://stackoverflow.com/a/44792751
> +  for plat in "${platforms[@]}"; do
> +    echo "\"$plat\""
> +    printf '"sha256-%s"\n' "$(get_libwebrtc_hash "$plat" "$version")"
> +  done |
> +  jq -n 'reduce inputs as $i ({}; . + { ($i): input })'

This feels like a lot of work for 2 platforms, could we just docstring the json with placeholders for the `$version`?
