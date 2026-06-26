From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canboat: init at 6.2.2
Date: Fri, 26 Jun 2026 22:49:48 +0000
Message-ID: <535847.patch.d86ba6f1ecfe@nixpkgs.nixlore.dev>
In-Reply-To: <535847@nixpkgs.nixlore.dev>
References: <535847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535847/commits/d86ba6f1ecfec9c97e0b2738f787bf1d5f6cdc1b
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canboat/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ca/canboat/package.nix

diff --git a/pkgs/by-name/ca/canboat/package.nix b/pkgs/by-name/ca/canboat/package.nix
new file mode 100644
index 000000000000..41fc6c9e949e
--- /dev/null
+++ b/pkgs/by-name/ca/canboat/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "canboat";
+  version = "6.2.2";
+
+  src = fetchFromGitHub {
+    owner = "canboat";
+    repo = "canboat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ptuhp5cvMbfc2+RmdygzsegGwWgIgkgAk3NQ76j1pMw=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  enableParallelBuilding = true;
+
+  # Upstream ships no usable install rule; binaries land in rel/<uname>-<arch>/.
+  installPhase = ''
+    runHook preInstall
+    installBin rel/*/*
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "NMEA 2000/CAN analysis and conversion toolkit";
+    homepage = "https://github.com/canboat/canboat";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.darkone ];
+    mainProgram = "analyzer";
+    platforms = lib.platforms.linux;
+  };
+})
