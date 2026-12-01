From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/87] kanboard: 1.2.52 -> 1.2.58
Date: Tue, 01 Dec 2026 15:28:39 +0000
Message-ID: <596149.patch.2f41bede80e8@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/2f41bede80e84b4e5962887256e6da5faa96cbaa
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanboard/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ka/kanboard/package.nix b/pkgs/by-name/ka/kanboard/package.nix
index b5b33964dc96..70b19ff4442f 100644
--- a/pkgs/by-name/ka/kanboard/package.nix
+++ b/pkgs/by-name/ka/kanboard/package.nix
@@ -10,23 +10,19 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kanboard";
-  version = "1.2.52";
+  version = "1.2.58";
 
   src = fetchFromGitHub {
     owner = "kanboard";
     repo = "kanboard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iI9Dyno1s9P9t7IxfDs5gQUl9yFyu2taXvKY0WnF2Q0=";
+    hash = "sha256-KLuaisx2DmAl2zpSgiv+AjP36+CtnBV91U33J5q1VHg=";
   };
 
   # CVE-2026-56774 / NIXPKGS-2026-2001: scope remember-me session removal to
   # the owning user so a session row can only be deleted by its owner.
   # Remove this patch once upgraded past 1.2.52.
   patches = [
-    (fetchpatch {
-      url = "https://github.com/kanboard/kanboard/commit/928c68aa2b7c00092dd71084d329b912e229f3d1.patch";
-      hash = "sha256-K616dTwAsLJAJMqY+DJjebfi6MV5wSICbd1iy6VynlM=";
-    })
   ];
 
   dontBuild = true;
