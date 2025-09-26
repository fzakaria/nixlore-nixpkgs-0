From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] love: use mesa instead of individual GL libraries
Date: Fri, 26 Sep 2025 09:32:56 +0000
Message-ID: <446288.patch.283dd11d1a81@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/283dd11d1a812fbcfae3f9fa42a96ccb7285a43c
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 6ee33d2693e6..edf8dce03a38 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -18,8 +18,7 @@
   libmodplug,
   mpg123,
   lua5_1,
-  libGL,
-  libGLU,
+  mesa,
   xorg,
 }:
 
@@ -57,8 +56,7 @@ stdenv.mkDerivation rec {
     lua5_1
   ]
   ++ lib.optionals stdenv.isLinux [
-    libGL
-    libGLU
+    mesa
     xorg.libX11
     xorg.libXext
     xorg.libXrandr
