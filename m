From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beye: init at 6.1.0
Date: Sat, 27 Sep 2025 12:27:54 +0000
Message-ID: <446630.patch.816fc0ed95c2@nixpkgs.nixlore.dev>
In-Reply-To: <446630@nixpkgs.nixlore.dev>
References: <446630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446630/commits/816fc0ed95c2d64795de81f500adc745fcbbb06a
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beye/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/be/beye/package.nix

diff --git a/pkgs/by-name/be/beye/package.nix b/pkgs/by-name/be/beye/package.nix
new file mode 100644
index 000000000000..aefff0ea05d0
--- /dev/null
+++ b/pkgs/by-name/be/beye/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchurl,
+  gcc13Stdenv,
+  gpm,
+  libX11,
+}:
+
+gcc13Stdenv.mkDerivation (finalAttrs: {
+  pname = "beye";
+  version = "6.1.0";
+
+  src = fetchurl {
+    url =
+      let
+        versionNoDots = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
+      in
+      "mirror://sourceforge/beye/biew/${finalAttrs.version}/biew-${versionNoDots}-src.tar.bz2";
+    hash = "sha256-LoXwPJCN1uyDJGH7+8eRaaM/TKzPSMj+YMvSn1+wbRc=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+  hardeningDisable = [ "format" ];
+
+  buildInputs = [
+    gpm
+    libX11
+  ];
+
+  configureFlags = [
+    "--with-x11incdir=${lib.getDev libX11}/include"
+    "--with-x11libdir=${lib.getLib libX11}/lib"
+  ];
+
+  meta = {
+    description = "Binary file vIEWer with built-in disassemblers and editor";
+    homepage = "https://sourceforge.net/projects/beye/";
+    changelog = "https://sourceforge.net/p/beye/news/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "biew";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
