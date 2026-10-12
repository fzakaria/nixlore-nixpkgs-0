From: "Jacob Bachmann" <jacob.bachmann@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isisdl: drop
Date: Mon, 12 Oct 2026 13:49:22 +0000
Message-ID: <573206.patch.de851e9f9755@nixpkgs.nixlore.dev>
In-Reply-To: <573206@nixpkgs.nixlore.dev>
References: <573206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573206/commits/de851e9f9755cad02d804322c742d11ef1de03ce
X-GitHub-Login: bchmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isisdl/package.nix | 58 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/is/isisdl/package.nix

diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
deleted file mode 100644
index 86de07a83bc2..000000000000
--- a/pkgs/by-name/is/isisdl/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  python3Packages,
-  util-linux,
-}:
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "isisdl";
-  version = "1.3.21";
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-YyR0A7NqmUcR+hQnQlIgBdU6CxfHtDOjR3q5I21ROCI=";
-  };
-
-  pyproject = true;
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    cryptography
-    requests
-    pyyaml
-    packaging
-    colorama
-    pyinotify
-    distro
-    psutil
-  ];
-
-  pythonRelaxDeps = [
-    "cryptography"
-    "requests"
-    "packaging"
-    "distro"
-    "psutil"
-  ];
-
-  buildInputs = [
-    util-linux # for runtime dependency `lsblk`
-  ];
-
-  # disable tests since they require valid login credentials
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/Emily3403/isisdl";
-    description = "Downloader for ISIS of TU-Berlin";
-    longDescription = ''
-      A downloading utility for ISIS of TU-Berlin.
-      Download all your files and videos from ISIS.
-    '';
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ bchmnn ];
-    mainProgram = "isisdl";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b50cb5171c17..766ee7caa401 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1246,6 +1246,7 @@ mapAliases {
   ir.lv2 = ir-lv2; # Added 2025-09-37
   ircdHybrid = warnAlias "'ircdHybrid' has been renamed to 'ircd-hybrid'" ircd-hybrid; # Added 2026-02-08
   iroh = throw "iroh has been split into iroh-dns-server and iroh-relay"; # Added 2025-11-06
+  isisdl = throw "'isisdl' has been removed, as it was deleted upstream"; # Added 2026-10-12
   isl_0_24 = throw "isl_0_24 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-10-18
   iso-flags-png-320x420 = throw "'iso-flags-png-320x420' has been renamed to/replaced by 'iso-flags-png-320x240'"; # Converted to throw 2025-10-27
   itktcl = throw "'itktcl' has been renamed to/replaced by 'tclPackages.itktcl'"; # Converted to throw 2025-10-27
