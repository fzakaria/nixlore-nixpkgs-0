From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: replace systemdMinimal dependency with systemdLibs
Date: Fri, 05 Jun 2026 20:47:54 +0000
Message-ID: <528572.patch.b2b912fd5279@nixpkgs.nixlore.dev>
In-Reply-To: <528572@nixpkgs.nixlore.dev>
References: <528572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528572/commits/b2b912fd5279a2b91affb6cfa5760e360ffc252b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 31231f32d736..723f80bcdc74 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -22,8 +22,8 @@
   docbook_xml_dtd_412,
   gtk-doc,
   coreutils,
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   elogind,
   buildPackages,
   withIntrospection ?
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # On Linux, fall back to elogind when systemd support is off.
-    (if useSystemd then systemdMinimal else elogind)
+    (if useSystemd then systemdLibs else elogind)
   ];
 
   propagatedBuildInputs = [
