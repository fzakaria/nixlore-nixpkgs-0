From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Mon, 28 Sep 2026 23:58:27 +0000
Message-ID: <553148.rc4128223202@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128223202
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
> @@ -1,14 +1,84 @@
> [...]
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/share/google/chrome"
> +    cp -r opt/google/chrome/WidevineCdm "$out/share/google/chrome/"
> +

Add the following so that Firefox can be easily pointed at this widevine package and use it successfully:
```
mkdir -p "$out/gmp-widevinecdm/system-installed"
ln -s "$out/share/google/chrome/WidevineCdm/manifest.json" "$out/gmp-widevinecdm/system-installed/manifest.json"
ln -s "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so" "$out/gmp-widevinecdm/system-installed/libwidevinecdm.so"
```
