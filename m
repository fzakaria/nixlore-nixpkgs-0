From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Thu, 03 Sep 2026 00:08:33 +0000
Message-ID: <538986.c5518277626@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5518277626
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we can apply [the Debian approach](https://salsa.debian.org/qt-kde-team/3rdparty/exiv2/-/commit/afc9400197ebf0a634e255b1b929d35d6eaabc4c) to fix the float handling:

```nix
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-ffloat-store -fexcess-precision=fast";
```
