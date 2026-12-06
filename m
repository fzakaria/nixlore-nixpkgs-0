From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pr-tracker: add missing git runtime dependency
Date: Sun, 06 Dec 2026 17:49:17 +0000
Message-ID: <598393.patch.077898fed647@nixpkgs.nixlore.dev>
In-Reply-To: <598393@nixpkgs.nixlore.dev>
References: <598393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598393/commits/077898fed647ee63acdd534ec2659bfd076f3a57
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pr-tracker/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pr-tracker/package.nix b/pkgs/by-name/pr/pr-tracker/package.nix
index 04c08dd04047..5f45c84f80c8 100644
--- a/pkgs/by-name/pr/pr-tracker/package.nix
+++ b/pkgs/by-name/pr/pr-tracker/package.nix
@@ -2,7 +2,9 @@
   rustPlatform,
   lib,
   fetchzip,
+  gitMinimal,
   openssl,
+  makeWrapper,
   pkg-config,
 }:
 
@@ -17,9 +19,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gD2J3yp2ICNU9bQSXp2ks5GV+vL76t278WwiWCsAT8k=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
   buildInputs = [ openssl ];
 
+  postInstall = ''
+    wrapProgram $out/bin/pr-tracker \
+        --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
   meta = {
     changelog = "https://git.qyliss.net/pr-tracker/plain/NEWS?h=${finalAttrs.version}";
     description = "Nixpkgs pull request channel tracker";
