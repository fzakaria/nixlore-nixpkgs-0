From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rogue: 5.4.4 -> 5.4.5
Date: Fri, 20 Nov 2026 22:24:31 +0000
Message-ID: <591039.patch.cb8800982562@nixpkgs.nixlore.dev>
In-Reply-To: <591039@nixpkgs.nixlore.dev>
References: <591039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591039/commits/cb8800982562db48fd338c25a56ee8391040b5f0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ro/rogue/package.nix | 34 +++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/rogue/package.nix b/pkgs/by-name/ro/rogue/package.nix
index f66364f06e45..ac7545da013b 100644
--- a/pkgs/by-name/ro/rogue/package.nix
+++ b/pkgs/by-name/ro/rogue/package.nix
@@ -2,22 +2,44 @@
   lib,
   stdenv,
   fetchurl,
-  ncurses5,
+  fetchpatch,
+  ncurses,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rogue";
-  version = "5.4.4";
+  # nixpkgs-update: no auto update
+  # rogueforge.net, the upstream, is gone and 5.4.5 was its last release
+  version = "5.4.5";
 
   src = fetchurl {
     urls = [
-      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue${finalAttrs.version}-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue${finalAttrs.version}-src.tar.gz"
-      "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue${finalAttrs.version}-src.tar.gz"
+      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue${finalAttrs.version}a-src.tar.gz/6c1470dab0bdc987d459ae1f0f59e622/rogue${finalAttrs.version}a-src.tar.gz"
+      "https://web.archive.org/web/20230819173224/http://rogue.rogueforge.net/files/rogue5.4/rogue${finalAttrs.version}a-src.tar.gz"
     ];
-    sha256 = "18g81274d0f7sr04p7h7irz0d53j6kd9j1y3zbka1gcqq0gscdvx";
+    hash = "sha256-bTjjj5WikeeFQWIifn0t4otR372nYXB6GQwtf2Kc9KY=";
   };
 
-  buildInputs = [ ncurses5 ];
+  patches = [
+    # Restoring a saved game crashes: the writers append a stray -1 after the string index
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/rogue/raw/8451c1f42fcd33c391f60464a2d37fb39bb458a3/f/rogue-5.4.5-writesave.patch";
+      extraPrefix = "";
+      hash = "sha256-MdajbUSAnuDaE8xvkPkdKG07jk3bupc1fWXszeUxuKQ=";
+    })
+    # Make Backspace erase in prompts
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/rogue/raw/8451c1f42fcd33c391f60464a2d37fb39bb458a3/f/rogue-5.4.5-backspace.patch";
+      hash = "sha256-eicpUh15iT5Fpcokm0Rer7ahR9T+Y2hQc1Jp4Xm2DTg=";
+    })
+    # Build with ncurses 6, whose structures are opaque
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/rogue/raw/8451c1f42fcd33c391f60464a2d37fb39bb458a3/f/rogue-5.4.5-ncurses.patch";
+      hash = "sha256-wZARWJhZ2iW3H7LJYD2GGROaEgC8rLA0HZwVKGsDm7M=";
+    })
+  ];
+
+  buildInputs = [ ncurses ];
 
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
