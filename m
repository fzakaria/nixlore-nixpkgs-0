From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pebble: backport mutex lock fix
Date: Fri, 14 Aug 2026 20:47:48 +0000
Message-ID: <552776.patch.17b0667983c3@nixpkgs.nixlore.dev>
In-Reply-To: <552776@nixpkgs.nixlore.dev>
References: <552776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552776/commits/17b0667983c3762d4999070004989028909dce53
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage `cvise` tests fail in` master` as:
https://hydra.nixos.org/log/7ladpa4h97x43xggsdb6ba59f6gxg04i-cvise-2.12.0.drv

```
    def unlink(self):
        """Ensure named semaphores are cleaned up on Posix OSes using spawn."""
        del self.reader_mutex
>       del self.writer_mutex
            ^^^^^^^^^^^^^^^^^
E       AttributeError: 'ChannelMutex' object has no attribute 'writer_mutex'
```

Let's backport upstreamed fix to repair it.

Co-authored-by: Tom <github@thunze.de>
---
 pkgs/development/python-modules/pebble/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pebble/default.nix b/pkgs/development/python-modules/pebble/default.nix
index 9b474f7898fd..272a6322f21b 100644
--- a/pkgs/development/python-modules/pebble/default.nix
+++ b/pkgs/development/python-modules/pebble/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pytestCheckHook,
   setuptools,
 }:
@@ -19,6 +20,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-B2TFhBA0TgN+maqH+eELR2tdGUoPq1t31t2NM+K22vQ=";
   };
 
+  patches = [
+    # Fix cvise regression: https://github.com/noxdafox/pebble/issues/164
+    (fetchpatch {
+      name = "fix-mutex.patch";
+      url = "https://github.com/noxdafox/pebble/commit/711c98f4193f4006f699e3d245d6855385eb267e.patch";
+      hash = "sha256-dCoOvCv1r9YKSsoKyyZ9rXLNhVmopWnXglBrO5be1Bw=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
