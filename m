From: "fboundp" <fboundp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Sat, 20 Jun 2026 03:02:41 +0000
Message-ID: <529958.c4756138188@nixpkgs.nixlore.dev>
In-Reply-To: <529958@nixpkgs.nixlore.dev>
References: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958#issuecomment-4756138188
X-GitHub-Login: fboundp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, <https://github.com/skarnet/skalibs/commit/9c25f19fa75504d8cbcd60737677e7f99341442b> forced macOS to use select instead of poll. However, the select wrapper `iopause_select` uses a `tv_sec` value over `INT_MAX` which `select` rejects either `EINVAL`.  I’m using this patch applied with `skalibs.overrideAttrs` in my overlay with success.

[iopause-select-tv-sec-clamp.patch](https://github.com/user-attachments/files/29155310/iopause-select-tv-sec-clamp.patch)

Filed <https://github.com/skarnet/skalibs/issues/9>.
