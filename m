From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.waste_collection_schedule: fix jumomind with python3.13
Date: Mon, 16 Feb 2026 11:54:17 +0000
Message-ID: <491008.patch.2b0f2dad81ec@nixpkgs.nixlore.dev>
In-Reply-To: <491008@nixpkgs.nixlore.dev>
References: <491008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491008/commits/2b0f2dad81ec92bb47abf14354eecbe16d9887d4
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../waste_collection_schedule/package.nix             | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
index 496225940afc..7611559caab3 100644
--- a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildHomeAssistantComponent,
+  fetchpatch,
   fetchFromGitHub,
   beautifulsoup4,
   cloudscraper,
@@ -9,8 +10,15 @@
   lxml,
   pycryptodome,
   pypdf,
+  pymupdf,
 }:
 
+let
+  fixEncodingPatch = fetchpatch {
+    url = "https://github.com/mampfes/hacs_waste_collection_schedule/commit/f5eb6f44ab40a1a14280ceb903f68195afb367d4.patch";
+    hash = "sha256-PmUb5MJpz6TttgUKeMZUmsD6ZQMO8+MVNI5pjQQYOQI=";
+  };
+in
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "waste_collection_schedule";
@@ -23,6 +31,8 @@ buildHomeAssistantComponent rec {
     hash = "sha256-+yt6kjUV+fqbOa7jj603XdGX7XtI8mXnCnmUjYFNA7c=";
   };
 
+  patches = [ fixEncodingPatch ];
+
   dependencies = [
     beautifulsoup4
     cloudscraper
@@ -31,6 +41,7 @@ buildHomeAssistantComponent rec {
     lxml
     pycryptodome
     pypdf
+    pymupdf
   ];
 
   meta = {
