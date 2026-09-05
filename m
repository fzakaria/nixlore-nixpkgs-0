From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hockeypuck: modernize
Date: Sat, 05 Sep 2026 21:24:54 +0000
Message-ID: <560330.patch.ca38f119027d@nixpkgs.nixlore.dev>
In-Reply-To: <560330@nixpkgs.nixlore.dev>
References: <560330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560330/commits/ca38f119027da54a468d32d3c68f0ecd4dbed72b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ho/hockeypuck-web/package.nix | 7 +++++++
 pkgs/by-name/ho/hockeypuck/package.nix     | 6 ++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hockeypuck-web/package.nix b/pkgs/by-name/ho/hockeypuck-web/package.nix
index 7e2abda87e2f..746af076f7eb 100644
--- a/pkgs/by-name/ho/hockeypuck-web/package.nix
+++ b/pkgs/by-name/ho/hockeypuck-web/package.nix
@@ -8,15 +8,22 @@
 stdenv.mkDerivation {
   pname = "hockeypuck-web";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   inherit (hockeypuck) version src;
 
   dontBuild = true; # We should just copy the web templates
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/
 
     cp -vr contrib/webroot $out/share/
     cp -vr contrib/templates $out/share/
+
+    runHook postInstall
   '';
 
   passthru.tests = nixosTests.hockeypuck;
diff --git a/pkgs/by-name/ho/hockeypuck/package.nix b/pkgs/by-name/ho/hockeypuck/package.nix
index 96f52efedbe1..e7a10a162498 100644
--- a/pkgs/by-name/ho/hockeypuck/package.nix
+++ b/pkgs/by-name/ho/hockeypuck/package.nix
@@ -9,11 +9,13 @@ buildGoModule (finalAttrs: {
   pname = "hockeypuck";
   version = "2.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hockeypuck";
     repo = "hockeypuck";
-    rev = finalAttrs.version;
-    sha256 = "sha256-EyXLOttABKMFKjXD/L1tXx7kvO2TEy2VZT8SIZJeLsI=";
+    tag = finalAttrs.version;
+    hash = "sha256-EyXLOttABKMFKjXD/L1tXx7kvO2TEy2VZT8SIZJeLsI=";
   };
 
   modRoot = "src/hockeypuck/";
