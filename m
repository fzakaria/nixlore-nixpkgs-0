From: "Ben Haskins" <ben.haskins@spang.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shantell-sans: init at 1.011
Date: Sun, 31 May 2026 17:56:02 +0000
Message-ID: <526443.patch.245d220928cc@nixpkgs.nixlore.dev>
In-Reply-To: <526443@nixpkgs.nixlore.dev>
References: <526443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526443/commits/245d220928cc72aa59f9147c1338df587d1cc49f
X-GitHub-Login: benhaskins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.5 Flash)
---
 pkgs/by-name/sh/shantell-sans/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sh/shantell-sans/package.nix

diff --git a/pkgs/by-name/sh/shantell-sans/package.nix b/pkgs/by-name/sh/shantell-sans/package.nix
new file mode 100644
index 000000000000..43f205fd2bea
--- /dev/null
+++ b/pkgs/by-name/sh/shantell-sans/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "shantell-sans";
+  version = "1.011";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  src = fetchzip {
+    url = "https://github.com/arrowtype/shantell-sans/releases/download/${finalAttrs.version}/Shantell_Sans_${finalAttrs.version}.zip";
+    hash = "sha256-xgE4BSl2A7yeVP5hWWUViBDoU8pZ8KkJJrsSfGRIjOk=";
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  meta = {
+    description = "A marker-style variable font by ArrowType and Shantell Martin";
+    homepage = "https://github.com/arrowtype/shantell-sans";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      benhaskins
+    ];
+  };
+})
