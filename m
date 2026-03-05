From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: patch version info
Date: Thu, 05 Mar 2026 06:55:09 +0000
Message-ID: <496800.patch.76a2fa545269@nixpkgs.nixlore.dev>
In-Reply-To: <496800@nixpkgs.nixlore.dev>
References: <496800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496800/commits/76a2fa5452690a741398cb86884d4d646ce92c66
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
index a45ceebe8179..252cd4c10ca0 100644
--- a/pkgs/by-name/cu/cue/package.nix
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -25,10 +25,14 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  postPatch = ''
+    substituteInPlace internal/cueversion/version.go \
+      --replace-fail "return cueMod.Version" "return \"v${finalAttrs.version}\""
+  '';
+
   ldflags = [
     "-s"
     "-w"
-    "-X cuelang.org/go/cmd/cue/cmd.version=v${finalAttrs.version}"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -45,7 +49,7 @@ buildGoModule (finalAttrs: {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
         command = "cue version";
-        version = "v${finalAttrs.version}";
+        version = "cue version v${finalAttrs.version}";
       };
     };
   };
