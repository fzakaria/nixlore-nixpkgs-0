From: "torstenboettjer" <torsten.boettjer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rescile-ce: init at 0.1.185
Date: Wed, 08 Jul 2026 16:31:14 +0000
Message-ID: <539662.patch.1b4e4f9b3c87@nixpkgs.nixlore.dev>
In-Reply-To: <539662@nixpkgs.nixlore.dev>
References: <539662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539662/commits/1b4e4f9b3c873d1d542d1946afdaecafc6f51ec6
X-GitHub-Login: torstenboettjer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescile-ce/package.nix | 59 ++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/re/rescile-ce/package.nix

diff --git a/pkgs/by-name/re/rescile-ce/package.nix b/pkgs/by-name/re/rescile-ce/package.nix
new file mode 100644
index 000000000000..82465ebb37f5
--- /dev/null
+++ b/pkgs/by-name/re/rescile-ce/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  patchelf,
+}:
+let
+  version = "0.1.185";
+
+  platform =
+    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
+      {
+        url = "https://updates.rescile.com/v${version}/rescile-ce-linux-amd64";
+        sha256 = "a6bfe6230e7ef6d62dfa1217274a05ed9ac95228df52a3bdfeece64746fa6839"; # Adjust if 0.1.185 hash differs
+        metaPlatforms = [ "x86_64-linux" ];
+      }
+    else if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 then
+      {
+        url = "https://updates.rescile.com/v${version}/rescile-ce-darwin-arm64";
+        sha256 = "5546c884b4b5200936d35eb6a5ad8634ace93c01d67229a955011678ce5d773a"; # Adjust if 0.1.185 hash differs
+        metaPlatforms = [ "aarch64-darwin" ];
+      }
+    else
+      throw "rescile-ce: unsupported platform ${stdenv.hostPlatform.system}";
+in
+stdenv.mkDerivation {
+  pname = "rescile-ce";
+  inherit version;
+
+  src = fetchurl {
+    inherit (platform) url sha256;
+  };
+
+  dontUnpack = true;
+
+  # Mandatory modern Nixpkgs standards flags
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -Dm755 $src $out/bin/rescile-ce
+  '';
+
+  fixupPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
+    ${patchelf}/bin/patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}" \
+      $out/bin/rescile-ce
+  '';
+
+  meta = {
+    description = "Rescile Community Edition";
+    homepage = "https://www.rescile.com";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = platform.metaPlatforms;
+    mainProgram = "rescile-ce";
+  };
+}
