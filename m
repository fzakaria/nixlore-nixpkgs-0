From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rollo-printer: init at 1.8.4
Date: Wed, 15 Apr 2026 15:32:48 +0000
Message-ID: <510328.patch.900522d30e46@nixpkgs.nixlore.dev>
In-Reply-To: <510328@nixpkgs.nixlore.dev>
References: <510328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510328/commits/900522d30e46b2f315df154cddd76604a351b670
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2271c2b82c717443d30d1080d55f88757b72869)
---
 pkgs/by-name/ro/rollo-printer/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ro/rollo-printer/package.nix

diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
new file mode 100644
index 000000000000..a6fde4edb3f1
--- /dev/null
+++ b/pkgs/by-name/ro/rollo-printer/package.nix
@@ -0,0 +1,36 @@
+{
+  cups,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rollo-printer";
+  version = "1.8.4";
+
+  src = fetchurl {
+    url = "https://rollo-main.b-cdn.net/driver-dl/linux/rollo-cups-driver-${finalAttrs.version}.tar.gz";
+    hash = "sha256-v61/5HY25cvhVbHF+dXOOGrDfZZzvvicJEy7MKTAG10=";
+  };
+
+  nativeBuildInputs = [ cups ];
+
+  buildInputs = [ cups ];
+
+  makeFlags = [
+    "CUPS_DATADIR=${placeholder "out"}/share/cups"
+    "CUPS_SERVERBIN=${placeholder "out"}/lib/cups"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "CUPS driver for Rollo label printers";
+    homepage = "https://www.rollo.com/driver-linux/";
+    license = with lib.licenses; gpl3Plus;
+    maintainers = with lib.maintainers; [ shymega ];
+    platforms = cups.meta.platforms;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
