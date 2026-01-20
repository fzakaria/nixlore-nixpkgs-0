From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] scrutiny-collector: 0.8.1 -> 1.7.2; change upstream
Date: Tue, 20 Jan 2026 00:20:27 +0000
Message-ID: <481809.patch.a63f4b371a96@nixpkgs.nixlore.dev>
In-Reply-To: <481809@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809/commits/a63f4b371a96ae2bb1a3c1a4b13eb31f660d4f7e
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny-collector/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
index 05eefcbd9861..92a97f6e1317 100644
--- a/pkgs/by-name/sc/scrutiny-collector/package.nix
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -8,22 +8,22 @@
   nix-update-script,
 }:
 let
-  version = "0.8.1";
+  version = "1.7.2";
 in
 buildGoModule rec {
   inherit version;
   pname = "scrutiny-collector";
 
   src = fetchFromGitHub {
-    owner = "AnalogJ";
+    owner = "Starosdev";
     repo = "scrutiny";
     tag = "v${version}";
-    hash = "sha256-WoU5rdsIEhZQ+kPoXcestrGXC76rFPvhxa0msXjFsNg=";
+    hash = "sha256-xoXL8yLrYyjpkxLmbFQz/pp2BauJAU82x1FcslHCPoE=";
   };
 
   subPackages = "collector/cmd/collector-metrics";
 
-  vendorHash = "sha256-SiQw6pq0Fyy8Ia39S/Vgp9Mlfog2drtVn43g+GXiQuI=";
+  vendorHash = "sha256-nfL+44lKBmAcScoV0AHotSotQz4Z3kHIpePERuncM6c=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -47,9 +47,10 @@ buildGoModule rec {
 
   meta = {
     description = "Hard disk metrics collector for Scrutiny";
-    homepage = "https://github.com/AnalogJ/scrutiny";
+    homepage = "https://github.com/Starosdev/scrutiny";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samasaur ];
     mainProgram = "scrutiny-collector-metrics";
+    platforms = lib.platforms.linux;
   };
 }
