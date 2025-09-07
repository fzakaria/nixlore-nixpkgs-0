From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] muffin: Fix Qt apps crashing on wayland
Date: Sun, 07 Sep 2025 10:27:53 +0000
Message-ID: <440871.patch.f20519d66a57@nixpkgs.nixlore.dev>
In-Reply-To: <440871@nixpkgs.nixlore.dev>
References: <440871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440871/commits/f20519d66a57581ef8bf767147c598fe8c1d45c9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffin/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index a6e5f521e004..0844df43a89b 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   cairo,
   cinnamon-desktop,
@@ -62,6 +63,13 @@ stdenv.mkDerivation rec {
     (replaceVars ./fix-paths.patch {
       inherit zenity;
     })
+
+    # Fix Qt apps crashing on wayland
+    # https://github.com/linuxmint/muffin/pull/739
+    (fetchpatch {
+      url = "https://github.com/linuxmint/muffin/commit/760e2a3046e13610c4fda1291a9a28e589d2bd93.patch";
+      hash = "sha256-D0u8UxW5USzMW9KlP3Y4XCWxrQ1ySufDv+eCbrAP71c=";
+    })
   ];
 
   nativeBuildInputs = [
