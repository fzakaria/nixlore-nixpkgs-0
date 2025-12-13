From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 15:34:31 +0000
Message-ID: <464475.c3649546945@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649546945
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying the certificate in the `curlOptsList` can temporarily avoid this issue for the build. Perhaps we should revert this commit first.

```nix
src = fetchurl {
  # ...
  curlOptsList = [
    "--cacert"
    "${cacert}/etc/ssl/certs/ca-bundle.crt"
  ];
};
```
