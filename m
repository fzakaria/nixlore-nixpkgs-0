From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobtools: init at 0-unstable-2012-10-24
Date: Tue, 07 Oct 2025 18:18:11 +0000
Message-ID: <449594.patch.f4da32726289@nixpkgs.nixlore.dev>
In-Reply-To: <449594@nixpkgs.nixlore.dev>
References: <449594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449594/commits/f4da327262897a1c5a3fe510fa161f0594c23aaf
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/bl/blobtools/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bl/blobtools/package.nix

diff --git a/pkgs/by-name/bl/blobtools/package.nix b/pkgs/by-name/bl/blobtools/package.nix
new file mode 100644
index 000000000000..8326de7b9dd6
--- /dev/null
+++ b/pkgs/by-name/bl/blobtools/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "blobtools";
+  version = "0-unstable-2012-10-24";
+
+  src = fetchFromGitHub {
+    owner = "AndroidRoot";
+    repo = "BlobTools";
+    rev = "6186e33baa10ce6f1c738d7b91eb5153743105af";
+    hash = "sha256-zg0A5Dm3255jqcioK45P2uzDnaaSAUkl4WtCJh77IuQ=";
+  };
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 {blobpack,blobunpack} -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/AndroidRoot/BlobTools";
+    description = "Tools for modifiying ASUS Transformer firmware";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "blobpack";
+  };
+}
