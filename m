From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inter-nerdfont: fix meta
Date: Mon, 26 Oct 2026 05:59:39 +0000
Message-ID: <579096.patch.6db37468705f@nixpkgs.nixlore.dev>
In-Reply-To: <579096@nixpkgs.nixlore.dev>
References: <579096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579096/commits/6db37468705f6d346cd12507b9f1d35b9f386420
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inter-nerdfont/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inter-nerdfont/package.nix b/pkgs/by-name/in/inter-nerdfont/package.nix
index c708a745691a..72be34051823 100644
--- a/pkgs/by-name/in/inter-nerdfont/package.nix
+++ b/pkgs/by-name/in/inter-nerdfont/package.nix
@@ -27,10 +27,19 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://gitlab.com/mid_os/inter-nerdfont";
+    homepage = "https://rsms.me/inter/";
     description = "NerdFont patch of the Inter font";
-    license = lib.licenses.ofl;
+    license =
+      with lib.licenses;
+      AND [
+        ofl
+        mit
+        asl20
+        cc-by-40
+        unlicense
+      ];
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.midischwarz12 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
 }
