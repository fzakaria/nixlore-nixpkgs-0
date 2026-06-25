From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 12:07:37 +0000
Message-ID: <527621.rc3474221463@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473826791@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473826791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3474221463
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,445 @@
> [...]
> +    def fetch(url, *opts):
> +        """GET/POST `url` (with cookies) and return the response body."""
> +        return dex1.succeed(f"curl -s {COOKIES} {' '.join(opts)} '{url.strip()}'")
> +
> +
> +    def extract_csrf(html):
> +        match = re.search(r'name="csrf" value="([^"]+)"', html)
> +        assert match is not None, f"unable to find csrf token in {html}"

I added `t.assertIsNotNone`, but I needed to keep `assert()` for type checking (as `group()` is not defined on `Match | None`).
