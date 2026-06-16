From: "Prize" <git@wetrustinprize.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-bin: init at 2.3.0
Date: Tue, 16 Jun 2026 19:06:10 +0000
Message-ID: <532419.patch.85b3b9e4f7fa@nixpkgs.nixlore.dev>
In-Reply-To: <532419@nixpkgs.nixlore.dev>
References: <532419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532419/commits/85b3b9e4f7fa0c73bb0cc1c337aa77fd524fe4f1
X-GitHub-Login: wetrustinprize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-bin/package.nix | 65 ++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ze/zennotes-bin/package.nix

diff --git a/pkgs/by-name/ze/zennotes-bin/package.nix b/pkgs/by-name/ze/zennotes-bin/package.nix
new file mode 100644
index 000000000000..b10a5edf75cd
--- /dev/null
+++ b/pkgs/by-name/ze/zennotes-bin/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  electron_41,
+  lib,
+}:
+let
+  electron = electron_41;
+in
+stdenv.mkDerivation rec {
+  pname = "ZenNotes";
+  version = "2.3.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/ZenNotes/zennotes/releases/download/v${version}/ZenNotes-${version}-linux-x86_64.AppImage";
+    sha256 = "sha256-IvFGK7n3KQVGETmt6hQUy+bZNTOCkfuwH8ifl4KTxxw=";
+    name = "${pname}-${version}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname;
+    inherit version;
+    inherit src;
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/${pname} $out/share/applications
+
+    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+    cp -a ${appimageContents}/ZenNotes.desktop $out/share/applications/${pname}.desktop
+    cp -a ${appimageContents}/usr/share/icons $out/share
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --add-flags $out/share/${pname}/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+  '';
+
+  meta = {
+    description = "ZenNotes is a keyboard-first Markdown notes app with a shared product core and multiple runtimes";
+    homepage = "https://github.com/ZenNotes/zennotes";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wetrustinprize ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
