From: "Patrick Louis" <patrick.louis@linked-planet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 20 Aug 2025 04:42:33 +0000
Message-ID: <435169.patch.0512c8ca8937@nixpkgs.nixlore.dev>
In-Reply-To: <435169@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169/commits/0512c8ca89378bd609c739d793442eda839673ac
X-GitHub-Login: p-louis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering this is the official LSP implementation it will supersede
`kotlin-language-server` in the long run.

Release notes:
https://github.com/Kotlin/kotlin-lsp/releases/tag/kotlin-lsp%2Fv0.253.10629
---
 pkgs/by-name/ko/kotlin-lsp/package.nix | 65 ++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotlin-lsp/package.nix

diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
new file mode 100644
index 000000000000..12ee1384398a
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -0,0 +1,65 @@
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
+stdenv.mkDerivation rec {
+  pname = "kotlin-lsp";
+  version = "0.253.10629";
+  src = fetchzip {
+    stripRoot = false;
+    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-${version}.zip";
+    hash = "sha256-LCLGo3Q8/4TYI7z50UdXAbtPNgzFYtmUY/kzo2JCln0=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mkdir -p $out/native
+    mkdir -p $out/bin
+    cp -r lib/* $out/lib
+    ls -la
+    cp -r native/* $out/native
+    chmod +x kotlin-lsp.sh
+    cp "kotlin-lsp.sh" "$out/kotlin-lsp.sh"
+    ln -s $out/kotlin-lsp.sh $out/bin/kotlin-lsp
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
+    wrapProgram "$out/bin/kotlin-lsp" --set JAVA_HOME ${openjdk} --prefix PATH : ${
+      lib.strings.makeBinPath [
+        openjdk
+        maven
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Kotlin LSP";
+    longDescription = ''
+      Official LSP implementation for Kotlin code completion, linting and more
+      for any editor/IDE'';
+    maintainers = with lib.maintainers; [ p-louis ];
+    homepage = "https://github.com/Kotlin/kotlin-lsp";
+    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/main/RELEASES.md";
+    license = lib.licenses.als20;
+    platforms = lib.platforms.unix;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "kotlin-lsp";
+  };
+}
