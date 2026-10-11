From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] groestlcoin: fix build with boost 1.91
Date: Sun, 11 Oct 2026 21:23:32 +0000
Message-ID: <572971.patch.50ff40455a02@nixpkgs.nixlore.dev>
In-Reply-To: <572971@nixpkgs.nixlore.dev>
References: <572971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572971/commits/50ff40455a02430e6604073a9e33d6097ef81a27
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the Bitcoin Core 29.x backport that defines the multi_index
containers with indexed_by directly, which boost >= 1.91 requires.

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/gr/groestlcoin/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gr/groestlcoin/package.nix b/pkgs/by-name/gr/groestlcoin/package.nix
index c5d4818514a8..929c859953b2 100644
--- a/pkgs/by-name/gr/groestlcoin/package.nix
+++ b/pkgs/by-name/gr/groestlcoin/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   installShellFiles,
@@ -40,6 +41,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "17b83jch717d91srw1yc93p8ndl894ld9gx916wyy6jis07px6xh";
   };
 
+  patches = [
+    # Fix build with boost >= 1.91; backported to Bitcoin Core 29.x
+    (fetchpatch {
+      url = "https://github.com/bitcoin/bitcoin/commit/546598b73675bd5663de6df8f4e3a23a0e7eceb7.patch";
+      hash = "sha256-labzgMLJm1ZkeN/aGgUEooqWPy+XD1t5A89G+TPebpY=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
