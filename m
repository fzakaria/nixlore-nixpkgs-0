From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 17:23:49 +0000
Message-ID: <464475.c3649638761@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649638761
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `__structuredAttrs`, `SSL_CERT_FILE` gets defined in `$NIX_ATTRS_SH_FILE` as:

```sh
declare SSL_CERT_FILE='/nix/store/m65dckzfgr1lr90g5v6jx0iynnz38nsk-nss-cacert-3.115/etc/ssl/certs/ca-bundle.crt'
```

I suspect without `__structuredAttrs`, `derivation` will _export_ the variable instead of only _declaring_ it?

Adding:
```sh
# Export SSL_CERT_FILE so curl can see it
export SSL_CERT_FILE="$SSL_CERT_FILE"
```

to builder.sh seems to fix the issue.

EDIT: https://github.com/NixOS/nixpkgs/pull/470503
