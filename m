From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatcat: Fix build
Date: Sun, 17 May 2026 08:59:26 +0000
Message-ID: <521197.patch.9b97aacc8c57@nixpkgs.nixlore.dev>
In-Reply-To: <521197@nixpkgs.nixlore.dev>
References: <521197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521197/commits/9b97aacc8c5732c5f07d4c8b6784b26a5e227e13
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatcat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fa/fatcat/package.nix b/pkgs/by-name/fa/fatcat/package.nix
index 15c339aec600..ef044c634407 100644
--- a/pkgs/by-name/fa/fatcat/package.nix
+++ b/pkgs/by-name/fa/fatcat/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  env = {
+    CXXFLAGS = "-std=c++11";
+  };
+
   nativeBuildInputs = [
     cmake
   ];
