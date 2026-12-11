From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-lpmd: limit platforms to linux x86
Date: Fri, 11 Dec 2026 03:49:49 +0000
Message-ID: <600612.patch.6b12440aedc3@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/6b12440aedc32e70f674d7b13a5e67d7315389b0
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-lpmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index 026df11167b7..66ca3e387925 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       power-efficient CPUs and disabling the rest, and restores the system from
       Low Power Mode by activating all CPUs.
     '';
-    platforms = lib.platforms.linux;
+    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86;
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.merrkry ];
     mainProgram = "intel_lpmd";
