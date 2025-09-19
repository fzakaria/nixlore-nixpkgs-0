From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-digital-rain: init at 0-unstable-2025-05-06
Date: Fri, 19 Sep 2025 22:00:54 +0000
Message-ID: <444452.patch.e21c843e5280@nixpkgs.nixlore.dev>
In-Reply-To: <444452@nixpkgs.nixlore.dev>
References: <444452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444452/commits/e21c843e52809bd8df2bfcfea1556052a1d514dd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-digital-rain/package.nix        | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-digital-rain/package.nix

diff --git a/pkgs/by-name/ma/matrix-digital-rain/package.nix b/pkgs/by-name/ma/matrix-digital-rain/package.nix
new file mode 100644
index 000000000000..7065350f03e1
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-digital-rain/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  bashNonInteractive,
+  coreutils,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "matrix-digital-rain";
+  version = "0-unstable-2025-05-06";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wick3dr0se";
+    repo = "matrix";
+    rev = "132403458b7cff2287edd2c404cfdefe327b276b";
+    hash = "sha256-0PFaCLhs2xBYhpIyzd5PM05gNkQdiVZjOl7iTXnGFCU=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  buildInputs = [ bashNonInteractive ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D matrix --target-directory=$out/bin
+    wrapProgram $out/bin/matrix \
+      --prefix PATH : ${lib.makeBinPath [ coreutils ]}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Matrix digital rain implemented in Bash";
+    homepage = "https://github.com/wick3dr0se/matrix";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "matrix";
+    platforms = lib.platforms.all;
+  };
+}
