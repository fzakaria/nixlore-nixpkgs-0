From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Mon, 26 Oct 2026 18:12:04 +0000
Message-ID: <575985.rc4380812120@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.d034dd2cb172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4380812120
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
> @@ -0,0 +1,69 @@
> [...]
> +
> +# args: <flutter_webrtc_version>
> +get_libwebrtc_version() {
> +  local version="$1"
> +  local url="https://raw.githubusercontent.com/flutter-webrtc/flutter-webrtc/refs/tags/v${version}/third_party/libwebrtc_version.ini"
> +
> +  # (crudest possible ini parsing lol)
> +  curl -L "$url" | grep 'binary_version' | cut -d'=' -f2 | tr -d ' '

could we use `pkgs.yq-go` replacing this and the jq usage above (so that we only bring in yq and not yq and jq)

```sh
yq '.libwebrtc.binary_version' libwebrtc_version.ini
libwebrtc.m150.7871.07
```
