From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: 0.6.0 -> 0.7.0
Date: Mon, 09 Nov 2026 11:06:33 +0000
Message-ID: <585390.patch.4520da49b0e6@nixpkgs.nixlore.dev>
In-Reply-To: <585390@nixpkgs.nixlore.dev>
References: <585390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585390/commits/4520da49b0e6a54bf7204d5e387de8a1b0af1bcc
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eitsupi/arf/releases/tag/v0.7.0
---
 pkgs/by-name/ar/arf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index f9a121e56d9c..e5419d4c5be1 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.6.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -24,16 +24,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eMmuk4g7+vVFa2VuvbsEuRAGpPzh/hv016hz3rHBnmc=";
+    hash = "sha256-aBQ5LDrw0rYV8A2zWb+d75QvxNKvkwuFXF0MnNx7wi0=";
   };
 
-  cargoHash = "sha256-aVb3SwPKpgQXPRQJpSQxlor0AFVoPtXfH7bndkwHnfk=";
+  cargoHash = "sha256-G9njgL/jcCrT1bLOQL+owcgkQpdsMSfA+aD26Og9O1Y=";
 
   # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
   # which does not exist inside the build sandbox.
   postPatch = ''
     substituteInPlace \
-      crates/arf-console/tests/tui/support.rs \
+      crates/arf-console/tests/tui_tests/support/builder.rs \
       --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
   '';
 
