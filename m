From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xeus-zmq: 1.3.0 -> 4.1.1, modernize
Date: Mon, 09 Nov 2026 03:11:40 +0000
Message-ID: <585241.patch.f9524d1e679f@nixpkgs.nixlore.dev>
In-Reply-To: <585241@nixpkgs.nixlore.dev>
References: <585241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585241/commits/f9524d1e679f1857a4fd01717166ea75875b14ce
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeus-zmq/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
index ae4374163458..64a96fd4514f 100644
--- a/pkgs/by-name/xe/xeus-zmq/package.nix
+++ b/pkgs/by-name/xe/xeus-zmq/package.nix
@@ -1,26 +1,25 @@
 {
-  lib,
-  clangStdenv,
-  fetchFromGitHub,
   cmake,
   cppzmq,
+  fetchFromGitHub,
+  lib,
   libuuid,
   nlohmann_json,
   openssl,
+  stdenv,
   xeus,
-  xtl,
   zeromq,
 }:
 
-clangStdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xeus-zmq";
-  version = "1.3.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "jupyter-xeus";
     repo = "xeus-zmq";
-    rev = "${version}";
-    hash = "sha256-CrFb0LDb6akCfFnwMSa4H3D3A8KJx9Kiejw6VeV3IDs=";
+    tag = finalAttrs.version;
+    hash = "sha256-D/1rKU2CrDv9Y7CVluo9RnDvVGQfAbJX/iynLRdCPQA=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -30,7 +29,6 @@ clangStdenv.mkDerivation rec {
     libuuid
     openssl
     xeus
-    xtl
     zeromq
   ];
 
@@ -43,4 +41,4 @@ clangStdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ thomasjm ];
     platforms = lib.platforms.all;
   };
-}
+})
