From: "ElSebas41" <achavezaiquipa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] native-cli: init at 0.9.5
Date: Thu, 20 Aug 2026 05:02:08 +0000
Message-ID: <554596.patch.ada1b12e97b9@nixpkgs.nixlore.dev>
In-Reply-To: <554596@nixpkgs.nixlore.dev>
References: <554596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554596/commits/ada1b12e97b9a9e536480473c81da3e8ab5d6664
X-GitHub-Login: ElSebas41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/native-cli/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/na/native-cli/package.nix

diff --git a/pkgs/by-name/na/native-cli/package.nix b/pkgs/by-name/na/native-cli/package.nix
new file mode 100644
index 000000000000..ffefac620b95
--- /dev/null
+++ b/pkgs/by-name/na/native-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenvNoCC,
+  zig_0_16,
+  makeWrapper,
+  native-sdk,
+  lib,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "native-cli";
+  inherit (native-sdk) version;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = native-sdk;
+
+  nativeBuildInputs = [
+    makeWrapper
+    zig_0_16
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $TMPDIR/zig-cache
+    zig build cli lib --global-cache-dir $TMPDIR/zig-cache
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec $out/bin $out/lib
+
+    cp zig-out/bin/native $out/libexec/native
+    makeWrapper $out/libexec/native $out/bin/native \
+        --set NATIVE_SDK_PATH ${native-sdk}
+
+    cp -r zig-out/lib/* $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Toolkit for building native desktop apps";
+    homepage = "https://native-sdk.dev";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.ElSebas41 ];
+  };
+})
