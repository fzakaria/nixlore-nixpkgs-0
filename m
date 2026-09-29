From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Tue, 29 Sep 2026 00:04:44 +0000
Message-ID: <553148.rc4128255942@nixpkgs.nixlore.dev>
In-Reply-To: <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev> <553148.patch.7f00858a49c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#discussion_r4128255942
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update.py b/pkgs/by-name/wi/widevine-cdm/update.py
> @@ -0,0 +1,63 @@
> [...]
> +    sri = subprocess.check_output(
> +        ["nix", "hash", "convert", "--hash-algo", "sha256", "--to", "sri", hash],
> +        text=True
> +    ).strip()
> +    return sri
> +
> +def main() -> None:
> +    version = get_latest_version()

Update this line to be:
`googleChromeVersion = get_latest_google_chrome_version()
