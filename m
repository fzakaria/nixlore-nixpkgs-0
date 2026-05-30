From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] base24-schemes: init at 0-unstable-2025-11-08
Date: Sat, 30 May 2026 14:52:05 +0000
Message-ID: <525983.patch.f996090d1c65@nixpkgs.nixlore.dev>
In-Reply-To: <525983@nixpkgs.nixlore.dev>
References: <525983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525983/commits/f996090d1c65b2b5d177abbf6805c230685fbbd5
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base24-schemes/package.nix | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ba/base24-schemes/package.nix

diff --git a/pkgs/by-name/ba/base24-schemes/package.nix b/pkgs/by-name/ba/base24-schemes/package.nix
new file mode 100644
index 000000000000..f8bef3510d3a
--- /dev/null
+++ b/pkgs/by-name/ba/base24-schemes/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  base16-schemes,
+}:
+stdenv.mkDerivation {
+  pname = "base24-schemes";
+  inherit (base16-schemes) version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes
+    install base24/*.yaml $out/share/themes/
+
+    runHook postInstall
+  '';
+
+  meta = base16-schemes.meta // {
+    description = "Base24 color schemes from Tinted Theming";
+    maintainers = with lib.maintainers; [ nyxar77 ];
+  };
+}
