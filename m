From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailer: cleanup
Date: Tue, 04 Nov 2025 17:04:35 +0000
Message-ID: <458526.patch.4771490e8ed2@nixpkgs.nixlore.dev>
In-Reply-To: <458526@nixpkgs.nixlore.dev>
References: <458526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458526/commits/4771490e8ed242ae297989ff84dc53d4f2a2302f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailer/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/tailer/package.nix b/pkgs/by-name/ta/tailer/package.nix
index fd39be43ddf0..7f2ddec8ede4 100644
--- a/pkgs/by-name/ta/tailer/package.nix
+++ b/pkgs/by-name/ta/tailer/package.nix
@@ -6,14 +6,14 @@
   tailer,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "tailer";
   version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "hionay";
     repo = "tailer";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gPezz2ksqdCffgdAHwU2NMTar2glp5YGfA5C+tMYPtE=";
   };
 
@@ -21,8 +21,7 @@ buildGoModule rec {
 
   ldflags = [
     "-s"
-    "-w"
-    "-X=main.version=${version}"
+    "-X=main.version=${finalAttrs.version}"
   ];
 
   passthru.tests = {
@@ -31,11 +30,11 @@ buildGoModule rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "CLI tool to insert lines when command output stops";
     homepage = "https://github.com/hionay/tailer";
-    license = licenses.mit;
     maintainers = [ ];
+    license = lib.licenses.mit;
     mainProgram = "tailer";
   };
-}
+})
