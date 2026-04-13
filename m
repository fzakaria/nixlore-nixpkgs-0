From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: apply #4201 for regression in `script` and update patches
Date: Mon, 13 Apr 2026 08:42:20 +0000
Message-ID: <509485.c4235034592@nixpkgs.nixlore.dev>
In-Reply-To: <509485@nixpkgs.nixlore.dev>
References: <509485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509485#issuecomment-4235034592
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually just include util-linux patches directly, so to verify:

```
$ curl -L https://github.com/util-linux/util-linux/pull/4201.patch | sha256sum
a14eb098d321f3c6b5b66f2f30b32e30525840ed5d3fca5449a65fde084bc553  -
$ curl https://raw.githubusercontent.com/numinit/nixpkgs/69166ebf188db81bb852f355ed43554a54abcb08/pkgs/by-name/ut/util-linux/script-backward-compat-and-memory-leaks.patch | sha256sum
a14eb098d321f3c6b5b66f2f30b32e30525840ed5d3fca5449a65fde084bc553  -
```

Edit: We can use fetchurl here because we fixed the bootstrap ages ago, but not fetchpatch.
