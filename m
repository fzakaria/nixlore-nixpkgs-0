From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Sat, 24 Oct 2026 13:12:33 +0000
Message-ID: <553148.rc4367228211@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4367228211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/package.nix b/pkgs/by-name/wi/widevine-cdm/package.nix
> @@ -1,14 +1,91 @@
> [...]
> +  pname = "widevine-cdm";
> +  version = "4.10.3112.0";
> +  googleChromeVersion = "155.0.8059.79";
> +
> +  src = fetchurl {
> +    url = "https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_${finalAttrs.googleChromeVersion}-1_${currentPlatform.debArch}.deb";
> +    inherit (currentPlatform) hash;
> +  };

Maybe we can extract the archive already here and only keep the directory with the extension? That would reduce the build closure size drastically.
