From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: update license from gpl2 to npsl
Date: Sun, 08 Nov 2026 04:47:27 +0000
Message-ID: <584828.patch.6c677c62094b@nixpkgs.nixlore.dev>
In-Reply-To: <584828@nixpkgs.nixlore.dev>
References: <584828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584828/commits/6c677c62094b994f9824b6209e14f01c54cb6bb3
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nmap switched from gpl2 to npsl as of 7.92.
---
 pkgs/by-name/nm/nmap/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index eb517d99d818..a7980e03c0c9 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -102,7 +102,13 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free and open source utility for network discovery and security auditing";
     homepage = "http://www.nmap.org";
     changelog = "https://nmap.org/changelog.html#${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.mkLicense {
+      shortName = "NPSL";
+      fullName = "Nmap Public Source License";
+      free = false;
+      redistributable = true;
+      url = "https://svn.nmap.org/nmap/LICENSE";
+    };
     platforms = lib.platforms.all;
     mainProgram = "nmap";
     maintainers = with lib.maintainers; [
