From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sx-go: 0.5.0 -> 0.6.0
Date: Sat, 14 Nov 2026 12:28:10 +0000
Message-ID: <588132.patch.6db214108f3b@nixpkgs.nixlore.dev>
In-Reply-To: <588132@nixpkgs.nixlore.dev>
References: <588132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588132/commits/6db214108f3b425bafccf938051272b3bcdc5b8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/v-byte-cpu/sx/compare/v0.5.0...v0.6.0

Changelog: https://github.com/v-byte-cpu/sx/releases/tag/v0.6.0
---
 pkgs/by-name/sx/sx-go/package.nix | 29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sx/sx-go/package.nix b/pkgs/by-name/sx/sx-go/package.nix
index 393f07a6477d..0409e8186164 100644
--- a/pkgs/by-name/sx/sx-go/package.nix
+++ b/pkgs/by-name/sx/sx-go/package.nix
@@ -2,46 +2,35 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   libpcap,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "sx-go";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "v-byte-cpu";
     repo = "sx";
-    rev = "v${version}";
-    sha256 = "sha256-HTIzA1QOVn3V/hGUu7wLIYUNYmcJ/FXi2yr6BGRizZA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1KG1NKDzznKvXdfNcwkh0sfU4J7i+UTCn6H4HdlQUms=";
   };
 
-  vendorHash = "sha256-TWRMNt6x8zuvhP1nz4R6IVCX+9HityvVpzxRhDiMyO4=";
+  vendorHash = "sha256-gGMdPvoUaYHTAvFlUZHjinpB6xYxvXmVZv0q+IhN00M=";
 
-  patches = [
-    # Fix darwin builds: https://github.com/v-byte-cpu/sx/pull/120
-    (fetchpatch {
-      name = "non-linux-method-signature.patch";
-      url = "https://github.com/v-byte-cpu/sx/commit/56457bfaa49eb6fbb7a33d7092d9c636b9c85895.patch";
-      hash = "sha256-0lCu3tZ0fEiC7qWfk1APLVwwrK9eovbVa/yG7OuXEWQ=";
-    })
-  ];
-
-  buildInputs = [
-    libpcap
-  ];
+  buildInputs = [ libpcap ];
 
   postFixup = ''
     # Rename binary to avoid conflict with sx
-    mv $out/bin/sx $out/bin/${pname}
+    mv $out/bin/sx $out/bin/${finalAttrs.pname}
   '';
 
   meta = {
     description = "Command-line network scanner";
     homepage = "https://github.com/v-byte-cpu/sx";
+    changelog = "https://github.com/v-byte-cpu/sx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "sx-go";
   };
-}
+})
