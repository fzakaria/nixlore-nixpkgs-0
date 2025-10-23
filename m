From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu: fix infinite loop on Zig 0.15.2
Date: Thu, 23 Oct 2025 17:01:07 +0000
Message-ID: <454965.patch.13c33dc3659c@nixpkgs.nixlore.dev>
In-Reply-To: <454965@nixpkgs.nixlore.dev>
References: <454965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454965/commits/13c33dc3659cb6a73bca87232207d2d44ec01e74
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdu/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 850f03521303..ddc2ab69c617 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   ncurses,
   pkg-config,
   zig_0_15,
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v9EJThQA7onP1ZIA6rlA8CXM3AwjgGcQXJhKPEhXv34=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Fix infinite loop when reading config file on Zig 0.15.2
+      url = "https://code.blicky.net/yorhel/ncdu/commit/f45224457687a55aa885aca8e7300f1fbf0af59b.patch";
+      hash = "sha256-80Igx1MOINdeufCsNoisNo3dJ2iUTpZIxyXy/KzQ1Ng=";
+    })
+  ];
+
   nativeBuildInputs = [
     zig_0_15.hook
     installShellFiles
