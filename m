From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: update license from gpl2 to npsl
Date: Sun, 08 Nov 2026 04:47:27 +0000
Message-ID: <584828.patch.a094e3df663b@nixpkgs.nixlore.dev>
In-Reply-To: <584828@nixpkgs.nixlore.dev>
References: <584828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584828/commits/a094e3df663bfd347114319a7249590eedf87ca2
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nmap switched from gpl2 to npsl as of 7.92.
---
 pkgs/by-name/nm/nmap/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index eb517d99d818..6b92fda19b76 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -102,7 +102,12 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free and open source utility for network discovery and security auditing";
     homepage = "http://www.nmap.org";
     changelog = "https://nmap.org/changelog.html#${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.mkLicense {
+      shortName = "NPSL";
+      fullName = "Nmap Public Source License";
+      free = false;
+      url = "https://svn.nmap.org/nmap/LICENSE";
+    };
     platforms = lib.platforms.all;
     mainProgram = "nmap";
     maintainers = with lib.maintainers; [
