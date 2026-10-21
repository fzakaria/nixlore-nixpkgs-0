From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 21 Oct 2026 14:46:09 +0000
Message-ID: <575985.rc4338244142@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4338244142
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
> @@ -0,0 +1,66 @@
> [...]
> +  done |
> +  jq -n 'reduce inputs as $i ({}; . + { ($i): input })'
> +}
> +
> +# args: <flutter_webrtc_version>
> +get_libwebrtc_version() {
> +  local version="$1"
> +  local url="https://github.com/flutter-webrtc/flutter-webrtc/raw/refs/tags/v$version/third_party/libwebrtc_version.ini"

I think usually the raw.githubusercontent.com is used, as that's where the -L even takes us, the raw.githubusercontent.com URL is also what is returned via the API. Do you think we should still use `/raw/refs`? [thinking there might be some reasons I'm not aware of]
```
https://raw.githubusercontent.com/flutter-webrtc/flutter-webrtc/refs/tags/v${version}/third_party/libwebrtc_version.ini
```
