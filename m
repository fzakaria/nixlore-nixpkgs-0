From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: add `patchelf` to `nativeBuildInputs`
Date: Tue, 13 Jan 2026 21:37:08 +0000
Message-ID: <479830.patch.a4ec66599759@nixpkgs.nixlore.dev>
In-Reply-To: <479830@nixpkgs.nixlore.dev>
References: <479830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479830/commits/a4ec6659975968162b79e0cf98155e44cbf628f9
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, I'm seeing the following warning:

patchelf: command not found
---
 pkgs/by-name/ne/netlify-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index cdb3a637e605..7639f86c9861 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -5,6 +5,7 @@
   lib,
   nix-update-script,
   nodejs,
+  patchelf,
   pkg-config,
   vips,
 }:
@@ -32,7 +33,10 @@ buildNpmPackage rec {
   inherit nodejs;
 
   buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    patchelf
+    pkg-config
+  ];
 
   passthru = {
     tests.test = callPackage ./test.nix { };
