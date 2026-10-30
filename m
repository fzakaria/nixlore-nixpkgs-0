From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergify-cli: init at 2026.10.11
Date: Fri, 30 Oct 2026 20:18:22 +0000
Message-ID: <581120.patch.33c0b8a77f2a@nixpkgs.nixlore.dev>
In-Reply-To: <581120@nixpkgs.nixlore.dev>
References: <581120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581120/commits/33c0b8a77f2a2f5a837079a599b90f69055b65da
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mergify-cli/package.nix | 90 +++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/me/mergify-cli/package.nix

diff --git a/pkgs/by-name/me/mergify-cli/package.nix b/pkgs/by-name/me/mergify-cli/package.nix
new file mode 100644
index 000000000000..9649682c8462
--- /dev/null
+++ b/pkgs/by-name/me/mergify-cli/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+let
+  # Map Nix system strings to the target triples used in Mergify release assets
+  target =
+    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
+      "x86_64-unknown-linux-gnu"
+    else if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 then
+      "aarch64-unknown-linux-gnu"
+    else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then
+      "x86_64-apple-darwin"
+    else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+      "aarch64-apple-darwin"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  version = "2026.10.11";
+
+  # Platform-specific source URLs and hashes
+  sources = {
+    "x86_64-unknown-linux-gnu" = {
+      url = "https://github.com/Mergifyio/mergify-cli/releases/download/${version}/mergify-${version}-x86_64-unknown-linux-gnu.tar.gz";
+      sha256 = "sha256-o8qo5RfEMgqoxyzp+sTmVyIlzBEvtU/iZPD/6HgHz4U=";
+    };
+    "aarch64-unknown-linux-gnu" = {
+      url = "https://github.com/Mergifyio/mergify-cli/releases/download/${version}/mergify-${version}-aarch64-unknown-linux-gnu.tar.gz";
+      sha256 = "sha256-1zWkkdxIeMc3aLxNxCGGhcJtTFAnzpBwlOdRCRIwIHA=";
+    };
+    "x86_64-apple-darwin" = {
+      url = "https://github.com/Mergifyio/mergify-cli/releases/download/${version}/mergify-${version}-x86_64-apple-darwin.tar.gz";
+      sha256 = "sha256-oQ5oYBgCREDyAlDjEpdEzWLd7N19As8gOPfCjPuilwc=";
+    };
+    "aarch64-apple-darwin" = {
+      url = "https://github.com/Mergifyio/mergify-cli/releases/download/${version}/mergify-${version}-aarch64-apple-darwin.tar.gz";
+      sha256 = "sha256-yDwZiwJ7wNw4a29W6zMGHz3+Vhv606KhQEFgk1yOUko=";
+    };
+  };
+
+  srcInfo = sources.${target};
+
+in
+stdenv.mkDerivation {
+  pname = "mergify-cli";
+  inherit version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    inherit (srcInfo) url sha256;
+  };
+
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+  buildInputs = [
+    stdenv.cc.cc.lib # Provides libgcc_s.so.1
+  ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    tar -xzf $src
+    install -Dm755 mergify $out/bin/mergify
+
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "mergify";
+    description = "Official CLI for Mergify";
+    homepage = "https://github.com/Mergifyio/mergify-cli";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = [ lib.maintainers.arntanguy ];
+  };
+}
