From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chromadb: fix build with sys libs
Date: Sat, 07 Nov 2026 05:22:38 +0000
Message-ID: <584283.patch.00434ec4230f@nixpkgs.nixlore.dev>
In-Reply-To: <584283@nixpkgs.nixlore.dev>
References: <584283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584283/commits/00434ec4230f1f8cf123540fad7ee8856758ea46
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/chromadb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index c5d7b70b8a31..3597186ad0b4 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -12,6 +12,7 @@
   protobuf,
   rustc,
   rustPlatform,
+  rust-jemalloc-sys,
   zstd-c,
 
   # dependencies
@@ -125,6 +126,8 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
+    rust-jemalloc-sys
     zstd-c
   ];
 
