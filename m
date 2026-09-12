From: "Jan Arends" <jan.arends@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tangleguard: init at 0.15.0
Date: Sat, 12 Sep 2026 19:09:37 +0000
Message-ID: <562671.patch.887826014095@nixpkgs.nixlore.dev>
In-Reply-To: <562671@nixpkgs.nixlore.dev>
References: <562671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562671/commits/8878260140957d8e781c087c6d0bc5d70a5a8d92
X-GitHub-Login: jaads
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangleguard/package.nix | 56 +++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ta/tangleguard/package.nix

diff --git a/pkgs/by-name/ta/tangleguard/package.nix b/pkgs/by-name/ta/tangleguard/package.nix
new file mode 100644
index 000000000000..44f5a97ff757
--- /dev/null
+++ b/pkgs/by-name/ta/tangleguard/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+let
+  version = "0.15.0";
+  target = stdenv.hostPlatform.rust.rustcTarget;
+  hashes = {
+    aarch64-apple-darwin = "aaf892452cb20bba2a788fcd5eebfd33b5c2e6408dfc14badec26c3dc1c7dc7b";
+    x86_64-apple-darwin = "04f99dc28efa643147bde828383ebf43bd3c23c35d0c271c768b23498ce10aec";
+    aarch64-unknown-linux-gnu = "7c0d928a865738c0f04312fef93cc0282dadcb083f8cc10f73225acf7060cce9";
+    x86_64-unknown-linux-gnu = "1434f3f1ac4dafc190107eaa72ad9ced49cc9e4a57170f6b3e3ff49b76db8508";
+  };
+in
+stdenv.mkDerivation {
+  pname = "tangleguard";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://tangleguard-cli-builds.s3.eu-central-1.amazonaws.com/v${version}/tangleguard-cli_${version}_${target}.tar.gz";
+    sha256 = hashes.${target} or (throw "tangleguard: unsupported platform ${target}");
+  };
+
+  sourceRoot = ".";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 tangleguard-cli* $out/bin/tangleguard-cli
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI that let's you query your source code from a dependency graph, and validates dependencies against predefined and custom rules. It's a code architecture explorer and linter.";
+    homepage = "https://tangleguard.com/apps/cli";
+    license = lib.licenses.unfreeRedistributable;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ jaads ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "tangleguard-cli";
+  };
+}
