From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] couchbase-shell: fix build with system libgit2 and sqlite
Date: Wed, 11 Nov 2026 18:40:10 +0000
Message-ID: <586851.patch.47bcc1e6c736@nixpkgs.nixlore.dev>
In-Reply-To: <586851@nixpkgs.nixlore.dev>
References: <586851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586851/commits/47bcc1e6c7368f694d5215153884120dc5943693
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/couchbase-shell/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/couchbase-shell/package.nix b/pkgs/by-name/co/couchbase-shell/package.nix
index 2653fa8d2c2f..8c7069bc9e00 100644
--- a/pkgs/by-name/co/couchbase-shell/package.nix
+++ b/pkgs/by-name/co/couchbase-shell/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  libgit2,
   stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
   openssl,
+  sqlite,
   testers,
   nix-update-script,
   couchbase-shell,
@@ -28,7 +30,9 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    libgit2
     openssl
+    sqlite
   ];
 
   # tests need couchbase server
