From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sat, 16 Aug 2025 14:14:00 +0000
Message-ID: <430636.c3193696015@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#issuecomment-3193696015
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes the size of the nixpkgs tarball to grow by 10MB.

```
$ gh api /repos/nixos/nixpkgs/tarball/$(git rev-parse 8baeaa3e949e52844b9cfda86af3c8cc1829dcd5^) | wc -c | numfmt --to=iec --suffix=B
44MB
$ gh api /repos/nixos/nixpkgs/tarball/$(git rev-parse 8baeaa3e949e52844b9cfda86af3c8cc1829dcd5) | wc -c | numfmt --to=iec --suffix=B
54MB
```

In particular, it's commit 917eb19a7968e206aeda7eacdff86deb1742b940 that does so.
