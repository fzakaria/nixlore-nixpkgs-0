From: "avhb" <66175168+avhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filen-cli-rs: init at 0.2.7
Date: Sat, 25 Jul 2026 02:13:09 +0000
Message-ID: <545467.patch.7e155746daf7@nixpkgs.nixlore.dev>
In-Reply-To: <545467@nixpkgs.nixlore.dev>
References: <545467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545467/commits/7e155746daf73ce90fbb55061b59b4184a247a8d
X-GitHub-Login: avhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-cli-rs/package.nix | 68 ++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/fi/filen-cli-rs/package.nix

diff --git a/pkgs/by-name/fi/filen-cli-rs/package.nix b/pkgs/by-name/fi/filen-cli-rs/package.nix
new file mode 100644
index 000000000000..15b4d90c1fa3
--- /dev/null
+++ b/pkgs/by-name/fi/filen-cli-rs/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+}:
+
+let
+  version = "0.2.7";
+
+  srcs = {
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/download/${version}/filen-cli-${version}-x86_64-unknown-linux-gnu";
+      hash = "sha256-0Fw6SnWFy7/pNtp6R5c4mCko30lXa9I3TItgi02IkYk=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/download/${version}/filen-cli-${version}-aarch64-unknown-linux-gnu";
+      hash = "sha256-7NqNNgVuUdiJTHA0APdFuqBwdUGcPNwFgWTMJ3CIssc=";
+    };
+    "x86_64-darwin" = fetchurl {
+      url = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/download/${version}/filen-cli-${version}-x86_64-apple-darwin";
+      hash = "sha256-dD2smdtJKK+fmZ8dI7w794tqDE6jiMuRqAr/p2ThdU8=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "filen-cli-rs";
+  inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+  ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src $out/bin/filen
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI tool for interacting with Filen cloud storage (Rust rewrite)";
+    homepage = "https://github.com/FilenCloudDienste/filen-rs";
+    changelog = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/tag/${version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.agpl3Only;
+    mainProgram = "filen";
+    maintainers = with lib.maintainers; [ avhb ];
+    platforms = builtins.attrNames srcs;
+  };
+})
