From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] speechd: change to fetchFromGitHub and add updatescript
Date: Fri, 17 Jul 2026 19:50:05 +0000
Message-ID: <543036.patch.0a755322902e@nixpkgs.nixlore.dev>
In-Reply-To: <543036@nixpkgs.nixlore.dev>
References: <543036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543036/commits/0a755322902e72470ce4f1946681fe6db8eebdce
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 6fa99d4e18ee..e426834ff25a 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -3,9 +3,10 @@
   lib,
   replaceVars,
   pkg-config,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch,
   testers,
+  nix-update-script,
   python3Packages,
   gettext,
   itstool,
@@ -43,9 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "speech-dispatcher";
   version = "0.12.1";
 
-  src = fetchurl {
-    url = "https://github.com/brailcom/speechd/releases/download/${finalAttrs.version}/speech-dispatcher-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-sUpSONKH0tzOTdQrvWbKZfoijn5oNwgmf3s0A297pLQ=";
+  src = fetchFromGitHub {
+    repo = "speechd";
+    owner = "brailcom";
+    tag = finalAttrs.version;
+    sha256 = "sha256-+DgbL5n4G5Hjwk5ymITwfVlSbBfI1hLjtcuRBZDGNTg=";
   };
 
   patches = [
@@ -154,6 +157,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script { };
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
   };
