From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: caddy
Date: Sun, 27 Jul 2025 15:59:24 +0000
Message-ID: <428860.c3124509457@nixpkgs.nixlore.dev>
In-Reply-To: <428860@nixpkgs.nixlore.dev>
References: <428860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428860#issuecomment-3124509457
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream docs](https://github.com/aksdb/caddy-cgi/?tab=readme-ov-file#requirements) indicated you should use `github.com/aksdb/caddy-cgi/v2` instead of `github.com/aksdb/caddy-cgi`:

> Note: If you build manually, beware to include the major version in the module path. For example xcaddy build --with=github.com/aksdb/caddy-cgi/v2.

```nix
caddy.withPlugins {
  plugins = [ "github.com/aksdb/caddy-cgi/v2@v2.2.6" ];
  hash = "sha256-pkq0PIdd4+uSyjXf24rDR6hfVVEg4YMBF6cS38W1vsA=";
}
```

Should work just fine
