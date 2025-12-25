From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] findutils: set passthru.updateScript
Date: Thu, 25 Dec 2025 22:58:09 +0000
Message-ID: <474210.patch.5b3ef25fdc74@nixpkgs.nixlore.dev>
In-Reply-To: <474210@nixpkgs.nixlore.dev>
References: <474210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474210/commits/5b3ef25fdc74603f08df8f48bfdbb777dfe308a6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findutils/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index e7d4f5bbd34d..10b2c99391cc 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   coreutils,
+  directoryListingUpdater,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -75,6 +76,11 @@ stdenv.mkDerivation rec {
   # or you can check libc/include/sys/cdefs.h in bionic source code
   hardeningDisable = lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
+  passthru.updateScript = directoryListingUpdater {
+    inherit pname version;
+    url = "https://ftp.gnu.org/gnu/findutils/";
+  };
+
   meta = {
     homepage = "https://www.gnu.org/software/findutils/";
     description = "GNU Find Utilities, the basic directory searching utilities of the GNU operating system";
