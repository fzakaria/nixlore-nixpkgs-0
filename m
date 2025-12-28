From: "Robin Marchart" <robin.marchart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyhaj: init at version 0.2.0
Date: Sun, 28 Dec 2025 15:25:33 +0000
Message-ID: <474820.patch.870448a6adb7@nixpkgs.nixlore.dev>
In-Reply-To: <474820@nixpkgs.nixlore.dev>
References: <474820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474820/commits/870448a6adb7026e68b790dba07f1762a661ef0e
X-GitHub-Login: RobinMarchart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyhaj/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyhaj/package.nix

diff --git a/pkgs/by-name/je/jellyhaj/package.nix b/pkgs/by-name/je/jellyhaj/package.nix
new file mode 100644
index 000000000000..432915e5104d
--- /dev/null
+++ b/pkgs/by-name/je/jellyhaj/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  mpv-unwrapped,
+  sqlite,
+  versionCheckHook,
+  mpris ? stdenv.isLinux,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "jellyhaj";
+  version = "0.2.0";
+  src = fetchFromGitHub {
+    owner = "owo-uwu-nyaa";
+    repo = "jellyhaj";
+    tag = "v0.2.0";
+    hash = "sha256-eZrCw0237tnYu9s/5s0QyX2CaIqW6rnMeYrLH2Wch9w=";
+  };
+  cargoHash = "sha256-ehzgNaDg3dNZzb5Qe8vk/ZDVglynm+wjVpafFS53iGk=";
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+  ];
+  buildInputs = [
+    sqlite
+    mpv-unwrapped
+  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  checkFlags = [
+    #some tests need internet access
+    "--skip=tests::properties"
+    "--skip=tests::node_map"
+    "--skip=tests::events"
+  ];
+  cargoTestFlags = [ "--workspace" ];
+  buildFeatures = lib.optional mpris "mpris";
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Terminal client for Jellyfin trying to reimplement parts of the web ui";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    mainProgram = "jellyhaj";
+    homepage = "https://github.com/owo-uwu-nyaa/jellyhaj";
+    maintainers = with lib.maintainers; [ RobinMarchart ];
+  };
+}
