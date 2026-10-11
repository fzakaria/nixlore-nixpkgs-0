From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diod: fix build with gcc 16, add meta.changelog
Date: Sun, 11 Oct 2026 19:53:21 +0000
Message-ID: <572934.patch.dbbb3c865a25@nixpkgs.nixlore.dev>
In-Reply-To: <572934@nixpkgs.nixlore.dev>
References: <572934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572934/commits/dbbb3c865a251018b589e91ede496883195d4791
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diod/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/di/diod/package.nix b/pkgs/by-name/di/diod/package.nix
index a3127d32ab80..864383c84200 100644
--- a/pkgs/by-name/di/diod/package.nix
+++ b/pkgs/by-name/di/diod/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # fix build w/ gcc 16
+    (fetchpatch {
+      url = "https://github.com/chaos/diod/commit/a8c55f0dd3ad9debc0e77b29ebde6e991d99d55d.patch";
+      hash = "sha256-Ws8DFGle9q/WMO5FJXm0WW3t1QL03Nbc/jfIsMUEx38=";
+    })
     # fix build w/ glibc-2.44
     (fetchpatch {
       url = "https://github.com/chaos/diod/commit/d56db0c55012c8a9ea2d3c72749022292c0f65b8.patch";
@@ -58,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "I/O forwarding server that implements a variant of the 9P protocol";
     homepage = "https://github.com/chaos/diod";
+    changelog = "https://github.com/chaos/diod/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ rnhmjoj ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
