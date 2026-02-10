From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: navidrome
Date: Tue, 10 Feb 2026 00:08:56 +0000
Message-ID: <481611.c3874561864@nixpkgs.nixlore.dev>
In-Reply-To: <481611@nixpkgs.nixlore.dev>
References: <481611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481611#issuecomment-3874561864
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the root cause seems to be this Golang bug: https://github.com/golang/go/issues/77387

which chokes on this line in Navidrome: https://github.com/navidrome/navidrome/blob/v0.59.0/adapters/taglib/taglib_wrapper.go#L4

using the workaround suggested in that issue, I was able to get Navidrome building with this change to the package:

```
--- orig.nix    2026-02-09 15:53:00.427744607 -0800
+++ default.nix 2026-02-09 16:02:38.882618988 -0800
@@ -61,6 +61,7 @@
   ];

   CGO_CFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-return-local-addr" ];
+  CGO_CFLAGS_ALLOW = ".*--define-prefix.*";

   postPatch = ''
     patchShebangs ui/bin/update-workbox.sh
```

the fix on Golang's side is marked for backport into 1.25.8, so I think that this workaround will only be necessary until 1.25.8 gets released upstream then pulled in by nixpkgs.
