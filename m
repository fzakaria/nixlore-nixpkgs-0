From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove outdated meta.broken check for pkgsStatic and brotliSupport
Date: Wed, 25 Feb 2026 19:03:01 +0000
Message-ID: <494111.c3961370014@nixpkgs.nixlore.dev>
In-Reply-To: <494111@nixpkgs.nixlore.dev>
References: <494111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494111#issuecomment-3961370014
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lixStatic before and after:

```
nix eval --expr "builtins.fetchurl \"https://httpbin.org/brotli\"" -vvvvvvvvv --impure

curl: [HTTP/2] [7] [:method: GET]
curl: [HTTP/2] [7] [:scheme: https]
curl: [HTTP/2] [7] [:authority: httpbin.org]
curl: [HTTP/2] [7] [:path: /brotli]
curl: [HTTP/2] [7] [user-agent: curl/8.18.0 Lix/2.94.0]
curl: [HTTP/2] [7] [accept: */*]
curl: [HTTP/2] [7] [accept-encoding: deflate, gzip, zstd]

finished download of 'https://httpbin.org/brotli'; curl status = 61, HTTP status = 200, body = 0 bytes
warning: error: unable to download 'https://httpbin.org/brotli': HTTP error 200 () (curl error code=61: Unrecognized content encoding type); retrying in 563ms ms (attempt 1/5)
```

```
curl: [HTTP/2] [1] OPENED stream for https://httpbin.org/brotli
curl: [HTTP/2] [1] [:method: GET]
curl: [HTTP/2] [1] [:scheme: https]
curl: [HTTP/2] [1] [:authority: httpbin.org]
curl: [HTTP/2] [1] [:path: /brotli]
curl: [HTTP/2] [1] [user-agent: curl/8.18.0 Lix/2.94.0]
curl: [HTTP/2] [1] [accept: */*]
curl: [HTTP/2] [1] [accept-encoding: deflate, gzip, br, zstd]
curl: Request completely sent off
```
