From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comet-gog: fix build with system aws-lc
Date: Tue, 10 Nov 2026 20:44:28 +0000
Message-ID: <586381.patch.01aa2e4b2573@nixpkgs.nixlore.dev>
In-Reply-To: <586381@nixpkgs.nixlore.dev>
References: <586381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586381/commits/01aa2e4b25731f5925c970f4d685526a582e4c31
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index bfaa5280ef7f..43a62296b990 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -6,7 +6,9 @@
   rustPlatform,
   fetchFromGitHub,
   protobuf,
+  pkg-config,
   sqlite,
+  aws-lc,
 
   meson,
   ninja,
@@ -51,9 +53,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # TECHNICALLY, we could remove this, but then we'd be using the vendored precompiled protoc binary...
   env.PROTOC = "protoc";
 
-  nativeBuildInputs = [ protobuf ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
 
-  buildInputs = [ sqlite ];
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
 
   passthru.dummy-service = stdenv.mkDerivation {
     pname = "galaxy-dummy-service";
