From: "Manuel F. Schmid" <3769324+mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] premake5: 5.0.0-beta4 -> 5.0.0-beta8
Date: Thu, 19 Feb 2026 21:24:33 +0000
Message-ID: <492252.patch.00166df84787@nixpkgs.nixlore.dev>
In-Reply-To: <492252@nixpkgs.nixlore.dev>
References: <492252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492252/commits/00166df84787de9edfcf2e22feed58212a3cd2a4
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/premake/5.nix       |  4 ++--
 .../tools/misc/premake/no-curl-ca.patch         | 17 +++--------------
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index e5f12a79fa25..440833f67896 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "premake5";
-  version = "5.0.0-beta4";
+  version = "5.0.0-beta8";
 
   src = fetchFromGitHub {
     owner = "premake";
     repo = "premake-core";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sNLCyIHWDW/8jIrMFCZAqtWsh4SRugqtPR4HaoW/Vzk=";
+    hash = "sha256-Tl/XU9Hy/VZw59S4K478EaLgE88/oTzLCe+DoVwtlcU=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/tools/misc/premake/no-curl-ca.patch b/pkgs/development/tools/misc/premake/no-curl-ca.patch
index 3004faa90c3f..498b190e850d 100644
--- a/pkgs/development/tools/misc/premake/no-curl-ca.patch
+++ b/pkgs/development/tools/misc/premake/no-curl-ca.patch
@@ -1,17 +1,8 @@
-From a26e36d55cd2447488e01b2ff4ac65e2596862cd Mon Sep 17 00:00:00 2001
-From: Ellie Hermaszewska <git@monoid.al>
-Date: Mon, 3 Oct 2022 16:50:33 +0800
-Subject: [PATCH] Do not set CURL_CA_BUNDLE
-
----
- contrib/curl/premake5.lua | 13 -------------
- 1 file changed, 13 deletions(-)
-
 diff --git a/contrib/curl/premake5.lua b/contrib/curl/premake5.lua
-index 474f5cfa..553bbd02 100644
+index b1e32fd..26dd399 100644
 --- a/contrib/curl/premake5.lua
 +++ b/contrib/curl/premake5.lua
-@@ -36,21 +36,6 @@ project "curl-lib"
+@@ -36,22 +36,6 @@ project "curl-lib"
  
  		-- find the location of the ca bundle
  		local ca = nil
@@ -24,6 +15,7 @@ index 474f5cfa..553bbd02 100644
 -			"/usr/local/share/certs/ca-root-nss.crt",
 -			"/etc/certs/ca-certificates.crt",
 -			"/etc/ssl/cert.pem",
+-			"/etc/ssl/cacert.pem",
 -			"/boot/system/data/ssl/CARootCertificates.pem" } do
 -			if os.isfile(f) then
 -				ca = f
@@ -33,6 +25,3 @@ index 474f5cfa..553bbd02 100644
  		if ca then
  			defines { 'CURL_CA_BUNDLE="' .. ca .. '"', 'CURL_CA_PATH="' .. path.getdirectory(ca) .. '"' }
  		end
--- 
-2.37.2
-
