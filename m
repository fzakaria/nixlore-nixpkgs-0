From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: set strictDeps, structuredAttrs
Date: Sun, 17 May 2026 19:18:47 +0000
Message-ID: <520763.c4472217565@nixpkgs.nixlore.dev>
In-Reply-To: <520763@nixpkgs.nixlore.dev>
References: <520763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520763#issuecomment-4472217565
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shebangs need patching. usually works to just add the desired shell (e.g. `bash`) to `buildInputs` and let stdenv's auto shebang patching do the rest.

```diff
$ diff -Naur /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4 /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4
diff -Naur /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu_path /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu_path
--- /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu_path	1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu_path	1970-01-01 00:00:01.000000000 +0000
@@ -1,4 +1,4 @@
-#!/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh
+#!/bin/sh

 cachedir="${XDG_CACHE_HOME:-"$HOME/.cache"}"
 cache="$cachedir/dmenu_run"
diff -Naur /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu_run /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu_run
--- /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu_run	1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu_run	1970-01-01 00:00:01.000000000 +0000
@@ -1,2 +1,2 @@
-#!/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh
-/nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu_path | /nix/store/7plqlgbw6pnyr7aa3j68zx1in4xzd80m-dmenu-5.4/bin/dmenu "$@" | ${SHELL:-"/bin/sh"} &
+#!/bin/sh
+/nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu_path | /nix/store/9i7w28i6jkf3l6fyq2iazd0klwwkz40z-dmenu-5.4/bin/dmenu "$@" | ${SHELL:-"/bin/sh"} &
```
