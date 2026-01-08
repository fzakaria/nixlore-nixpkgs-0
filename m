From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avanor: init at 0.5.8
Date: Thu, 08 Jan 2026 02:08:43 +0000
Message-ID: <477938.patch.b2daddd6996d@nixpkgs.nixlore.dev>
In-Reply-To: <477938@nixpkgs.nixlore.dev>
References: <477938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477938/commits/b2daddd6996d105394cf87bf0a9317b5e9f7f350
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avanor/package.nix | 63 ++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/av/avanor/package.nix

diff --git a/pkgs/by-name/av/avanor/package.nix b/pkgs/by-name/av/avanor/package.nix
new file mode 100644
index 000000000000..f7e14a11743f
--- /dev/null
+++ b/pkgs/by-name/av/avanor/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "avanor";
+  version = "0.5.8";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/avanor/avanor/${finalAttrs.version}/avanor-${finalAttrs.version}-src.tar.bz2";
+    hash = "sha256-j1W+g9mFRwuaUiAmP8h9CgpuK2DbvJd8HEk0cyE3nvM=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ ncurses ];
+
+  hardeningDisable = [ "format" ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-std=c++98"
+    "-fpermissive"
+  ];
+
+  makeFlags = [
+    "VERSION=${finalAttrs.version}"
+    "CC=${stdenv.cc.targetPrefix}c++"
+    "LD=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkPhase = ''
+    runHook preCheck
+
+    printf "Z" | ./avanor >/dev/null
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 avanor -t "$out/bin"
+    install -Dm644 README.txt changes.txt -t "$out/share/doc/avanor"
+    install -Dm644 manual/*.html manual/*.css -t "$out/share/doc/avanor/manual"
+    install -Dm644 COPYING -t "$out/share/licenses/avanor"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ADOM-like roguelike RPG for the terminal";
+    homepage = "http://avanor.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "avanor";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
