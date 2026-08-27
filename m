From: "Linus Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hamr: init at 1.1
Date: Thu, 27 Aug 2026 12:02:59 +0000
Message-ID: <557028.patch.6ee6b5ad7531@nixpkgs.nixlore.dev>
In-Reply-To: <557028@nixpkgs.nixlore.dev>
References: <557028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557028/commits/6ee6b5ad75317c0fe230621b6ba084a9db82ee69
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hamr is a link compressor. This commandline tool allows compressing and
decompressing links even without a connection to ha.mr.

Co-authored-by: Ross George <rpgeorg@clemson.edu>
---
 pkgs/by-name/ha/hamr/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ha/hamr/package.nix

diff --git a/pkgs/by-name/ha/hamr/package.nix b/pkgs/by-name/ha/hamr/package.nix
new file mode 100644
index 000000000000..2df44c85a97b
--- /dev/null
+++ b/pkgs/by-name/ha/hamr/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  makeWrapper,
+  nodejs,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "hamr";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "p2r3";
+    repo = "ha.mr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DeG0TVYrKm9JghUBtqL1YxvQAvtVUIVvoe8kVJEIeKE=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/lib
+    cp alphabets.js compress.js standalone.js $out/lib
+    makeWrapper ${lib.getExe nodejs} $out/bin/hamr \
+      --add-flags "$out/lib/standalone.js"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Static URL compressor and QR code optimizer";
+    homepage = "https://github.com/p2r3/ha.mr";
+    mainProgram = "hamr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.libewa ];
+  };
+  strictDeps = true;
+  __structuredAttrs = true;
+})
