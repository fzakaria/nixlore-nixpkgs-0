From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlt: fix darwin build
Date: Tue, 30 Dec 2025 03:39:49 +0000
Message-ID: <475215.patch.824b1a361888@nixpkgs.nixlore.dev>
In-Reply-To: <475215@nixpkgs.nixlore.dev>
References: <475215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475215/commits/824b1a361888e7dc81c2bd12dfb3c56218e288bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index 76b7924b2e2d..c11429ae5bc0 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -120,6 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enablePython [
     "-DSWIG_PYTHON=ON"
   ]
+  ++ lib.optionals (!enableJackrack) [
+    "-DMOD_JACKRACK=OFF"
+  ]
   ++ lib.optionals (qt == null) [
     "-DMOD_QT6=OFF"
   ]
