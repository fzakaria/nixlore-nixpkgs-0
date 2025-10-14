From: "Eduard Marbach" <mail@eduard-marbach.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] configarr: add package
Date: Tue, 14 Oct 2025 20:42:50 +0000
Message-ID: <452059.patch.c2a41a65d2ef@nixpkgs.nixlore.dev>
In-Reply-To: <452059@nixpkgs.nixlore.dev>
References: <452059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452059/commits/c2a41a65d2efc10c6c50c9cb11c4095ee50ea601
X-GitHub-Login: BlackDark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/configarr/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/co/configarr/package.nix

diff --git a/pkgs/by-name/co/configarr/package.nix b/pkgs/by-name/co/configarr/package.nix
new file mode 100644
index 000000000000..75ee0501f259
--- /dev/null
+++ b/pkgs/by-name/co/configarr/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  version = "1.17.1";
+  systemMap = {
+    "x86_64-linux" = {
+      url = "https://github.com/raydak-labs/configarr/releases/download/v${version}/configarr-linux-x64.tar.xz";
+      hash = "sha256:786d8c4c3921cbc4fc2df21ecdd3945046c178776db952bf3e038138f1ac8110";
+    };
+    "aarch64-linux" = {
+      url = "https://github.com/raydak-labs/configarr/releases/download/v${version}/configarr-linux-arm64.tar.xz";
+      hash = "sha256:9f2754176b54d44308b46dd2efb8a40d73aa5491c4d7f4b1325b0ed0c536577f";
+    };
+    "x86_64-darwin" = {
+      url = "https://github.com/raydak-labs/configarr/releases/download/v${version}/configarr-darwin-x64.tar.xz";
+      hash = "sha256:4016be5500b47c029d6c3a396d2624846ebc0dc0bfa1aeeb8fe5ad11d42f4a4f";
+    };
+    "aarch64-darwin" = {
+      url = "https://github.com/raydak-labs/configarr/releases/download/v${version}/configarr-darwin-arm64.tar.xz";
+      hash = "sha256:744239eba8566e91fbbcc64a685e25e434de55aae036af0e0256f297ce73f119";
+    };
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "configarr";
+  inherit version;
+
+  src = fetchurl (systemMap.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}"));
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 configarr $out/bin/configarr
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Sync TRaSH Guides + custom configs with *arr applications";
+    homepage = "https://configarr.de";
+    changelog = "https://github.com/raydak-labs/configarr/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ BlackDark ];
+    mainProgram = "configarr";
+    platforms = with lib.platforms; [ x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin ];
+  };
+}
