From: "Leon Schumacher" <leonsch@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pspy: include commit hash
Date: Thu, 27 Nov 2025 14:32:00 +0000
Message-ID: <465624.patch.fc848602b2b6@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624/commits/fc848602b2b6d0c4eeaff452ef90612299a6679f
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pspy/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
index 8e134fe25dc1..1150fec589b6 100644
--- a/pkgs/by-name/ps/pspy/package.nix
+++ b/pkgs/by-name/ps/pspy/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "pspy";
@@ -11,9 +12,18 @@ buildGoModule (finalAttrs: {
     owner = "DominicBreuker";
     repo = "pspy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7R4Tp0Q7wjAuTDukiehtRZOcTABr0YTnvrod9Jdwjok=";
+
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/.git_head
+      rm -rf $out/.git
+    '';
+
+    hash = "sha256-CPWoKxmjlGYP2kAC+LscOtrPpUjzpRoGTeohlw0mmh4=";
   };
 
+  vendorHash = "sha256-mgAsy2ufMDNpeCXG/cZ10zdmzFoGfcpCzPWIABnvJWU=";
+
   env.CGO_ENABLED = "0";
 
   ldflags = [
@@ -22,12 +32,18 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  preBuild = ''
+    ldflags+=" -X main.commit=$(<.git_head)"
+  '';
+
   # the various TestStart* tests defined in $src/internal/pspy/pspy_test.go
   # can in rare cases hit a race condition
   # ("Did not get message in time" or "Wrong message")
   checkFlags = [ "-skip=^TestStart" ];
 
-  vendorHash = "sha256-mgAsy2ufMDNpeCXG/cZ10zdmzFoGfcpCzPWIABnvJWU=";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  doInstallCheck = true;
 
   meta = with lib; {
     description = "Monitor linux processes without root permissions";
