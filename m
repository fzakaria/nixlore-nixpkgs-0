From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Mon, 28 Sep 2026 23:52:08 +0000
Message-ID: <553148.rc4128185593@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128185593
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
> @@ -1,14 +1,84 @@
> [...]
>  in
> -callPackage (targets."${stdenv.hostPlatform.system}" or targets.x86_64-linux) { inherit stdenv; }
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "widevine-cdm";
> +  version = "152.0.7977.82";
> +
> +  src = fetchurl {
> +    url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.version}-1_${currentPlatform.debArch}.deb";

Update `finalAttrs.version` to`finalAttrs.googleChromeVersion` so it references the new chrome version var as per previous comment
