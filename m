From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libks: 2.0.8 -> 2.0.9
Date: Wed, 28 Jan 2026 07:32:34 +0000
Message-ID: <484644.patch.ab55f6ce8895@nixpkgs.nixlore.dev>
In-Reply-To: <484644@nixpkgs.nixlore.dev>
References: <484644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484644/commits/ab55f6ce88950622949a6bc615c0d719d37dbb13
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libks/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libks/package.nix b/pkgs/by-name/li/libks/package.nix
index 35d17fcd4efb..e2e30187b84c 100644
--- a/pkgs/by-name/li/libks/package.nix
+++ b/pkgs/by-name/li/libks/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libks";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "signalwire";
     repo = "libks";
     tag = "v${version}";
-    hash = "sha256-cBNNCOm+NcIvozN4Z4XnZWBBqq0LVELVqXubQB4JMTU=";
+    hash = "sha256-XnNyzH+VdBHligJ5+ct835Mekw2DbxMboC06Umm2Zak=";
   };
 
   patches = [
@@ -63,6 +63,9 @@ stdenv.mkDerivation rec {
   # Something seems to go wrong with testwebsock2 when using parallelism
   enableParallelChecking = false;
 
+  # Some tests require this on Darwin
+  __darwinAllowLocalNetworking = true;
+
   passthru = {
     tests.freeswitch = freeswitch;
     updateScript = nix-update-script { };
