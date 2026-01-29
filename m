From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _86Box{,-with-roms}: fix build
Date: Thu, 29 Jan 2026 11:18:03 +0000
Message-ID: <485019.patch.f0ed2049bf82@nixpkgs.nixlore.dev>
In-Reply-To: <485019@nixpkgs.nixlore.dev>
References: <485019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485019/commits/f0ed2049bf82ad24c25266597ac2d06215972d6c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_8/_86Box/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/_8/_86Box/package.nix b/pkgs/by-name/_8/_86Box/package.nix
index 45ad748ab214..0edfd046ead7 100644
--- a/pkgs/by-name/_8/_86Box/package.nix
+++ b/pkgs/by-name/_8/_86Box/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   extra-cmake-modules,
   pkg-config,
@@ -49,7 +50,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-n68Ghhsv15TzpOMH4dBTNxa6AYwqN5s2C5pyO9VVaco=";
   };
 
-  patches = [ ./darwin.patch ];
+  patches = [
+    ./darwin.patch
+    # Fix build: Only make the fallthrough define available in C code
+    # https://github.com/86Box/86Box/issues/6607
+    (fetchpatch {
+      name = "fix-fallthrough-define-c-only.patch";
+      url = "https://github.com/86Box/86Box/commit/0092ce15de3efac108b961882f870a8c05e8c38f.patch";
+      hash = "sha256-DqjOtnyk6Zv9XHCLeuxD1wcLfvjGwGFvUWS0alXcchs=";
+    })
+  ];
 
   postPatch = ''
     substituteAllInPlace src/qt/qt_platform.cpp
