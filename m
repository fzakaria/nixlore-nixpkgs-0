From: "AhegaHOE" <ahegahoe+nixpkgs@hiyamacity.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotlin-debug-adapter: init at 0.4.4
Date: Fri, 04 Dec 2026 19:19:57 +0000
Message-ID: <597616.patch.07f8dd645ce2@nixpkgs.nixlore.dev>
In-Reply-To: <597616@nixpkgs.nixlore.dev>
References: <597616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597616/commits/07f8dd645ce2a3d63b4e4dce1383dc86da1fd596
X-GitHub-Login: AhegaHOE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ko/kotlin-debug-adapter/package.nix       | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotlin-debug-adapter/package.nix

diff --git a/pkgs/by-name/ko/kotlin-debug-adapter/package.nix b/pkgs/by-name/ko/kotlin-debug-adapter/package.nix
new file mode 100644
index 000000000000..7a704ad06aa6
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-debug-adapter/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  openjdk,
+  gradle,
+  makeWrapper,
+  maven,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kotlin-debug-adapter";
+  version = "0.4.4";
+  src = fetchzip {
+    url = "https://github.com/fwcd/kotlin-debug-adapter/releases/download/${finalAttrs.version}/adapter.zip";
+    hash = "sha256-gNbGomFcWqOLTa83/RWS4xpRGr+jmkovns9Sy7HX9bg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mkdir -p $out/bin
+    cp -r lib/* $out/lib
+    cp -r bin/* $out/bin
+  '';
+
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
+  buildInputs = [
+    openjdk
+    gradle
+  ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/kotlin-debug-adapter" --set JAVA_HOME ${openjdk} --prefix PATH : ${
+      lib.strings.makeBinPath [
+        openjdk
+        maven
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Kotlin debug adapter";
+    longDescription = ''
+      Kotlin/JVM debugging for any editor/IDE using the Debug Adapter Protocol
+    '';
+    maintainers = with lib.maintainers; [ AhegaHOE ];
+    homepage = "https://github.com/fwcd/kotlin-debug-adapter";
+    changelog = "https://github.com/fwcd/kotlin-debug-adapter/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "kotlin-debug-adapter";
+  };
+})
