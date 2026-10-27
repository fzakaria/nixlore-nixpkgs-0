From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/67] rocmPackages_10.rocgdb: init at 10.1
Date: Tue, 27 Oct 2026 04:26:27 +0000
Message-ID: <579526.patch.b6da8b203735@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/b6da8b203735148d534bf8d0e076a5aba415fd0e
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocgdb copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.rocgdb: 7.2.4 -> 10.1.0".

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix        | 2 ++
 pkgs/development/rocm-modules/10/rocgdb/default.nix | 7 ++++---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 76ea49641bb1..f10765a04559 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -90,6 +90,8 @@ let
 
       roctracer = self.callPackage ./roctracer { };
 
+      rocgdb = self.callPackage ./rocgdb { };
+
       rocdbgapi = self.callPackage ./rocdbgapi { };
 
       mscclpp = self.callPackage ../mscclpp { };
diff --git a/pkgs/development/rocm-modules/10/rocgdb/default.nix b/pkgs/development/rocm-modules/10/rocgdb/default.nix
index 121cf2567c22..72e5d0e966d8 100644
--- a/pkgs/development/rocm-modules/10/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/10/rocgdb/default.nix
@@ -23,13 +23,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocgdb";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "ROCgdb";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-oml/HLExnnjh7+axeWPZRWecpwK2BnzVOaGvXYhrxKs=";
+    # ROCgdb switched to the two-component therock-X.Y tag scheme in 10.0.
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-BenTuntdO+NUgzty0en2b7uaIvugISNU4rqxRG/Ka1w=";
   };
 
   nativeBuildInputs = [
