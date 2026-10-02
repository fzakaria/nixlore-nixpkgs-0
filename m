From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qxmledit: fix build by adding qmakeFlags
Date: Fri, 02 Oct 2026 19:39:42 +0000
Message-ID: <569554.patch.316deeeffaa8@nixpkgs.nixlore.dev>
In-Reply-To: <569554@nixpkgs.nixlore.dev>
References: <569554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569554/commits/316deeeffaa8dec00abd97f178aaf7d6052b1cf3
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmledit/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qx/qxmledit/package.nix b/pkgs/by-name/qx/qxmledit/package.nix
index e6a0a6ae9e31..18c60cf35008 100644
--- a/pkgs/by-name/qx/qxmledit/package.nix
+++ b/pkgs/by-name/qx/qxmledit/package.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
-  qmakeFlags = [ "CONFIG+=release" ];
+  qmakeFlags = [
+    "CONFIG+=release"
+    "CONFIG+=c++17"
+    "QMAKE_CXXFLAGS+=-Wno-unused-but-set-variable"
+  ];
 
   preConfigure = ''
     export QXMLEDIT_INST_DATA_DIR="$out/share/data"
