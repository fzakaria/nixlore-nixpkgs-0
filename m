From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] hunk: use installAgentSkills
Date: Mon, 31 Aug 2026 02:13:31 +0000
Message-ID: <558216.patch.f896ced67104@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216/commits/f896ced67104178cb8c9a82834f7f85395cd3369
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hu/hunk/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index aedabc1c267c..39be517fc5c5 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
+  installAgentSkills,
+  installShellFiles,
   writableTmpDirAsHomeHook,
 }:
 
@@ -68,6 +70,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     bun
+    installAgentSkills
+    installShellFiles
     writableTmpDirAsHomeHook
   ];
 
@@ -106,12 +110,13 @@ stdenv.mkDerivation {
     runHook postBuild
   '';
 
+  dontInstallAgentSkills = true;
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 hunk $out/bin/hunk
-    mkdir -p $out/share/skills/hunk
-    cp -R skills/hunk-review skills/hunk-extensions $out/share/skills/hunk/
+    installBin hunk
+    installSkill skills/hunk-extensions hunk
+    installSkill skills/hunk-review hunk
 
     runHook postInstall
   '';
