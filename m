From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Tue, 29 Sep 2026 00:07:51 +0000
Message-ID: <553148.rc4128272678@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128272678
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update.py b/pkgs/by-name/wi/widevine-cdm/update.py
> @@ -0,0 +1,63 @@
> [...]
> +        text=True
> +    ).strip()
> +    sri = subprocess.check_output(
> +        ["nix", "hash", "convert", "--hash-algo", "sha256", "--to", "sri", hash],
> +        text=True
> +    ).strip()
> +    return sri
> +

Add new function called `get_widevine_version()` that downloads the Google Chrome deb, extracts widevine manifest.json file and extracts the widevine version from the 'version' key in that file
