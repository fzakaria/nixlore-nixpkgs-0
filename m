From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grammalecte: update src.url
Date: Mon, 22 Dec 2025 19:16:31 +0000
Message-ID: <473326.rc2640971057@nixpkgs.nixlore.dev>
In-Reply-To: <473326.rc2640807445@nixpkgs.nixlore.dev>
References: <473326@nixpkgs.nixlore.dev> <473326.rc2640807445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473326#discussion_r2640971057
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -191,6 +191,7 @@ mapAliases {
>    gplaycli = throw "'gplaycli' has been removed as it was broken and lacked maintenance"; # Added 2025-11-09
>    gpy = throw "'gpy' has been removed as it is based on 'paramz', which was removed"; # added 2025-11-10
>    gradient_statsd = throw "'gradient_statsd' has been renamed to/replaced by 'gradient-statsd'"; # Converted to throw 2025-10-29
> +  grammalecte = throw "'grammalecte' ssl certs expired"; # Added 2025-12-22

Seems to be related to fetchurl calling curl with `--insecure` and `--fail` at the same time. Given any URL that returns 404, we get

```
> curl --insecure --fail https://example.com/this/does/not/exist.zip
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
```
