From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Source hash change: libqb-2.0.8
Date: Tue, 02 Dec 2025 06:30:51 +0000
Message-ID: <467036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467036
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce: `nix build github:nixos/nixpkgs/11f81a46e07346f444d739b532042c3f9db5b6a5#legacyPackages.x86_64-linux.libqb --option substitute false`

```
error: hash mismatch in fixed-output derivation '/nix/store/hz0bd7bnqzims6r2w821lfqrcnc27gw3-source.drv':
         specified: sha256-ZjxC7W4U8T68mZy/OvWj/e4W9pJIj2lVDoEjxXYr/G8=
            got:    sha256-xCwENbo9ONsFNiutebsIRqjmvtUz+qnlytvvlCC4P78=
```

```
$ diff -uar old new
diff -uar old/configure.ac new/configure.ac
--- old/configure.ac	1970-01-01 10:00:01.000000000 +1000
+++ new/configure.ac	2023-07-21 21:30:39.000000000 +1000
@@ -6,7 +6,7 @@
 dnl inject zero as a "patch" component of the version if missing in tag;
 dnl care to bump "X.Y.Z-yank" template below upon each release very desirable
 AC_INIT([libqb],
-	m4_esyscmd([build-aux/git-version-gen $(echo '002171bbc??HEAD -> main, tag: v2.0.8'\
+	m4_esyscmd([build-aux/git-version-gen $(echo '002171bbc??tag: v2.0.8'\
 	            | sed -ne 's/^[$]Format:[^$]*[$]$/.tarball-version/p;tend'\
 	                  -e 's/.*tag: v\([^, ][^, ]*\).*/\1-yank/;tv'\
 	                  -e 's/^\([[:xdigit:]][[:xdigit:]]*\).*/1.9.0-yank\1/'\
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467036
