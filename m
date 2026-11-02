From: "Arthur Koziel" <arthur@arthurkoziel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maqao: init at 2026.1.0
Date: Mon, 02 Nov 2026 06:29:24 +0000
Message-ID: <582106.patch.c439530fca73@nixpkgs.nixlore.dev>
In-Reply-To: <582106@nixpkgs.nixlore.dev>
References: <582106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582106/commits/c439530fca73b03df90f9af1c519a1e44bf9bbef
X-GitHub-Login: arthurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MAQAO is distributed as prebuilt, statically linked binaries for
x86_64-linux and aarch64-linux, so install the binary, man pages and
license directly from the release tarball and record binary native code
as the source provenance.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/ma/maqao/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ma/maqao/package.nix

diff --git a/pkgs/by-name/ma/maqao/package.nix b/pkgs/by-name/ma/maqao/package.nix
new file mode 100644
index 000000000000..b91f7abbe5dd
--- /dev/null
+++ b/pkgs/by-name/ma/maqao/package.nix
@@ -0,0 +1,57 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "maqao";
+  version = "2026.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl (
+    {
+      x86_64-linux = {
+        url = "https://www.maqao.org/maqao_archive/maqao.x86_64.${finalAttrs.version}.tar.xz";
+        hash = "sha256-tESTLDiGF+zFEd2LNkxXHroCFcBe6w4Su7xY7gWcAFY=";
+      };
+      aarch64-linux = {
+        url = "https://www.maqao.org/maqao_archive/maqao.aarch64.${finalAttrs.version}.tar.xz";
+        hash = "sha256-BeoS6YutLwkyztOAj7BSEePneq/X23o0BQOLX8ylMPI=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "maqao: unsupported system ${stdenv.hostPlatform.system}")
+  );
+
+  # Prebuilt, statically linked binaries, no patchelf needed.
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/maqao $out/bin/maqao
+    install -Dm644 man/man1/*.1 -t $out/share/man/man1
+    install -Dm644 LICENSE -t $out/share/licenses/maqao
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Performance analysis and optimization framework operating at binary level";
+    homepage = "https://www.maqao.org";
+    downloadPage = "https://www.maqao.org/download.html";
+    license = lib.licenses.lgpl3Plus;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "maqao";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    maintainers = [ lib.maintainers.arthurk ];
+  };
+})
