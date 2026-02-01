From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.skytemple-rust: fix for python>=3.14
Date: Sun, 01 Feb 2026 09:44:07 +0000
Message-ID: <485880.patch.26bd9c33659e@nixpkgs.nixlore.dev>
In-Reply-To: <485880@nixpkgs.nixlore.dev>
References: <485880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485880/commits/26bd9c33659e90930d59ec4880702cc81c1ac60b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 .../python-modules/skytemple-rust/default.nix            | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/skytemple-rust/default.nix b/pkgs/development/python-modules/skytemple-rust/default.nix
index aee9d1b0aaca..c4026e949f5d 100644
--- a/pkgs/development/python-modules/skytemple-rust/default.nix
+++ b/pkgs/development/python-modules/skytemple-rust/default.nix
@@ -32,7 +32,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9OgUuuMuo2l4YsZMhBZJBqKqbNwj1W4yidoogjcNgm8=";
   };
 
-  env.GETTEXT_SYSTEM = true;
+  env = {
+    GETTEXT_SYSTEM = true;
+
+    # Python 3.14 compatibility
+    # error: the configured Python interpreter version (3.14) is newer than PyO3's maximum supported
+    # version (3.13)
+    PYO3_USE_ABI3_FORWARD_COMPATIBILITY = 1;
+  };
 
   build-system = [
     setuptools-rust
