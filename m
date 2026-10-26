From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotbugs: init at 4.10.5
Date: Mon, 26 Oct 2026 23:58:37 +0000
Message-ID: <579444.patch.c8594a64e126@nixpkgs.nixlore.dev>
In-Reply-To: <579444@nixpkgs.nixlore.dev>
References: <579444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579444/commits/c8594a64e1267d98a0ffee7f28f41e6c04abb252
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotbugs/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotbugs/package.nix

diff --git a/pkgs/by-name/sp/spotbugs/package.nix b/pkgs/by-name/sp/spotbugs/package.nix
new file mode 100644
index 000000000000..c613f480340e
--- /dev/null
+++ b/pkgs/by-name/sp/spotbugs/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  jre,
+  unzip,
+  coreutils,
+  gnused,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "spotbugs";
+  version = "4.10.5";
+
+  src = fetchurl {
+    url = "https://github.com/spotbugs/spotbugs/releases/download/${finalAttrs.version}/spotbugs-${finalAttrs.version}.zip";
+    hash = "sha256-+Ouc9KyOGymz4pVnVB7vPzCzv0n/OIBnCnljCSzYqFk=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/spotbugs/bin $out/bin
+    cp -r lib plugin $out/libexec/spotbugs/
+    cp bin/spotbugs $out/libexec/spotbugs/bin/
+    install -Dm644 LICENSE*.txt -t $out/share/licenses/spotbugs
+    makeWrapper $out/libexec/spotbugs/bin/spotbugs $out/bin/spotbugs \
+      --set-default JAVA_HOME ${jre} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnused
+          jre
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Static analysis tool for finding bugs in Java programs";
+    homepage = "https://spotbugs.github.io/";
+    changelog = "https://github.com/spotbugs/spotbugs/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.lgpl21Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [ nyxar77 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "spotbugs";
+  };
+})
