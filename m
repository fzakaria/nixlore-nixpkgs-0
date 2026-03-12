From: "Yujonpradhananga" <yujonpradhan123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf-cli: rename from lnreader
Date: Thu, 12 Mar 2026 12:57:49 +0000
Message-ID: <499254.patch.8aa691bf3d12@nixpkgs.nixlore.dev>
In-Reply-To: <499254@nixpkgs.nixlore.dev>
References: <499254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499254/commits/8aa691bf3d12a4f02ab55fe5b4556c5222c1ab42
X-GitHub-Login: Yujonpradhananga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnreader/package.nix | 43 ----------------------------
 pkgs/by-name/pd/pdf-cli/package.nix  | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 44 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ln/lnreader/package.nix
 create mode 100644 pkgs/by-name/pd/pdf-cli/package.nix

diff --git a/pkgs/by-name/ln/lnreader/package.nix b/pkgs/by-name/ln/lnreader/package.nix
deleted file mode 100644
index 06cf04be4fb1..000000000000
--- a/pkgs/by-name/ln/lnreader/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  mupdf,
-  pkg-config,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "lnreader";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "Yujonpradhananga";
-    repo = "CLI-PDF-EPUB-reader";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JeVS0wnShlD4+UfnMsuHMYi6R7pse4Gvh0PdREwmG6k=";
-  };
-
-  vendorHash = "sha256-66rqTJeV6u4aVciifp41n2onx81w9KE0PGYHlVwsl54=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    mupdf
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Lightweight, fast and responsive terminal PDF/EPUB viewer with image support";
-    homepage = "https://github.com/Yujonpradhananga/CLI-PDF-EPUB-reader";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yujonpradhananga ];
-    mainProgram = "lnreader";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/pd/pdf-cli/package.nix b/pkgs/by-name/pd/pdf-cli/package.nix
new file mode 100644
index 000000000000..85fc0e7dc6ce
--- /dev/null
+++ b/pkgs/by-name/pd/pdf-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  mupdf,
+  pkg-config,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pdf-cli";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "Yujonpradhananga";
+    repo = "pdf-cli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TvfSauT9UWjQjkzQtepEVyxm/LaiCANmxMtVmjiw8kI=";
+  };
+
+  vendorHash = "sha256-LCIv135ywuq494hZbrKdbqkGPSsSlSkVQ9hCE8i7www=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mupdf
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Lightweight, fast and responsive terminal PDF/EPUB viewer with image support";
+    homepage = "https://github.com/Yujonpradhananga/pdf-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yujonpradhananga ];
+    mainProgram = "pdf-cli";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e6a6c584af00..90078b9c4d30 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1228,6 +1228,7 @@ mapAliases {
   llvmPackages_15 = throw "llvmPackages_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   llvmPackages_16 = throw "llvmPackages_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   llvmPackages_17 = throw "llvmPackages_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  lnreader = warnAlias "'lnreader' has been renamed to 'pdf-cli'" pdf-cli; # Added 2026-03-18
   lockfileProgs = warnAlias "'lockfileProgs' has been renamed to 'lockfile-progs'" lockfile-progs; # Added 2026-02-08
   loco-cli = throw "'loco-cli' has been renamed to/replaced by 'loco'"; # Converted to throw 2025-10-27
   log4j-detect = throw "'log4j-detect' has been removed, as it was unmaintained upstream and no longer relevant given that the Log4Shell vulnerability has been fixed."; # Added 2025-11-15
