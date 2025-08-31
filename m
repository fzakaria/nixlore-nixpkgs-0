From: "Aceroph" <aos92@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eiffel-studio-bin: init at 19.05
Date: Sun, 31 Aug 2025 18:07:10 +0000
Message-ID: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
In-Reply-To: <438978@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978/commits/beb06d518ee4ee52993d5ff0c2242d0c47060485
X-GitHub-Login: Aceroph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ei/eiffel-studio-bin/package.nix | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ei/eiffel-studio-bin/package.nix

diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
new file mode 100644
index 000000000000..6e8df83402c1
--- /dev/null
+++ b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
@@ -0,0 +1,84 @@
+{
+  autoPatchelfHook,
+  coreutils-full,
+  fetchzip,
+  gtk2,
+  lib,
+  makeWrapper,
+  stdenv,
+  xorg,
+}:
+
+let
+  platform =
+    {
+      "x86_64-linux" = "linux-x86-64";
+      "i386-linux" = "linux-x86";
+      "armv7-linux" = "linux-armv7";
+      "armv6-linux" = "linux-armv6";
+      "x86-64-darwin" = "macosx-x86-64";
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "eiffel-studio does not support architecture ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eiffelstudio-bin";
+  version = "19.05";
+  build = "103187";
+  libraries = [ ];
+  src = fetchzip {
+    url = "mirror://sourceforge/eiffelstudio/EiffelStudio%20${finalAttrs.version}/Build_${finalAttrs.build}/Eiffel_${finalAttrs.version}_gpl_${finalAttrs.build}-${platform}.tar.bz2";
+    hash = "sha256-Tt4u4hydiIXB7FQnaoE/GtJt0gYRMOaVdDDUgMrDJtU=";
+  };
+
+  fixupPhase = ''
+    runHook preFixup
+
+    cd $out/studio/spec/${platform}/include/
+    for cmd in "cp" "ln" "mv" "rm" "sed"; do
+      substituteInPlace config.sh --replace-fail $cmd=\'/bin/$cmd\' $cmd=\'${lib.getBin coreutils-full}/bin/$cmd\'
+    done
+
+    substituteInPlace config.sh --replace-fail ld=\'\$LD\' ld=\'ld\'
+
+    runHook postFixup
+  '';
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk2
+    xorg.libXtst
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r . $out
+
+    for file in $out/studio/spec/${platform}/bin/*; do
+      makeWrapper $file $out/bin/$(basename $file) \
+        --set ISE_EIFFEL $out \
+        --set ISE_PLATFORM ${platform}
+    done
+
+    ${lib.concatStringsSep "\n" (
+      lib.forEach finalAttrs.libraries (elib: "ln -s ${elib}/lib/* $out/contrib/library/")
+    )}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.eiffel.com/eiffelstudio/";
+    description = "IDE for one programming language, Eiffel";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aceroph ];
+    mainProgram = "estudio";
+  };
+})
