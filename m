From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Tue, 29 Sep 2026 00:01:41 +0000
Message-ID: <553148.rc4128240837@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128240837
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update.py b/pkgs/by-name/wi/widevine-cdm/update.py
> @@ -0,0 +1,63 @@
> [...]
> +    for arch, url in deb_urls.items():
> +        print(f"  Prefetching {arch} from {url}")
> +        hashes[arch] = prefetch_hash(url)
> +
> +    content = PACKAGE_NIX.read_text()
> +
> +    content = re.sub(r'version = "[^"]+";', f'version = "{version}";', content, count=1)
> +

add line to set new googleChromeVersion var in package.nix:
`content = re.sub(r'googleChromeVersion = "[^"]+";', f'googleChromeVersion = "{googleChromeVersion}";', content, count=1)`
