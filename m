From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plankc: init at 0.1.1
Date: Sun, 03 May 2026 14:27:28 +0000
Message-ID: <516123.patch.05ef3a4911a0@nixpkgs.nixlore.dev>
In-Reply-To: <516123@nixpkgs.nixlore.dev>
References: <516123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516123/commits/05ef3a4911a08980c4e8d6e4636bcbc837d6f5ee
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 0xferrous <0xferrous@proton.me>
---
 pkgs/by-name/pl/plankc/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/pl/plankc/package.nix

diff --git a/pkgs/by-name/pl/plankc/package.nix b/pkgs/by-name/pl/plankc/package.nix
new file mode 100644
index 000000000000..3ec69c18b3fd
--- /dev/null
+++ b/pkgs/by-name/pl/plankc/package.nix
@@ -0,0 +1,72 @@
+{
+  fetchFromGitHub,
+  lib,
+  mdbook,
+  makeWrapper,
+  rustPlatform,
+  stdenvNoCC,
+}:
+let
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "plankevm";
+    repo = "plank-monorepo";
+    tag = "v${version}";
+    hash = "sha256-4r/hYPlVIKzq1/50mivs6CJjObAS5Iq1inwRe1bFlzE=";
+  };
+
+  plank-docs = stdenvNoCC.mkDerivation {
+    pname = "plank-docs";
+    inherit version src;
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    sourceRoot = "${src.name}/plank-doc";
+
+    nativeBuildInputs = [ mdbook ];
+
+    buildPhase = ''
+      mdbook build
+    '';
+
+    installPhase = ''
+      mkdir -p $out/share/doc
+      cp -r book/. $out/share/doc/
+      cp -r src $out/share/doc/src
+    '';
+  };
+in
+rustPlatform.buildRustPackage {
+  pname = "plankc";
+  inherit version src;
+  __structuredAttrs = true;
+
+  sourceRoot = "${src.name}/plankc";
+  cargoHash = "sha256-BPHkNQGlAqUVvQs8Sx5w0SNyglg0pSETIFjuc0XQXzk=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Let plank know about its actual version.
+  env.PLANK_VERSION = version;
+
+  postInstall = ''
+    mkdir -p $out/share/doc $out/stdlib
+    cp -r ${plank-docs}/share/doc/. $out/share/doc/
+    cp -r ${src}/std/. $out/stdlib/
+    wrapProgram $out/bin/plank \
+      --set PLANK_DIR $out
+  '';
+
+  meta = {
+    changelog = "https://github.com/plankevm/plank-monorepo/releases/tag/v${version}";
+    description = "Compiler for Plank, an EVM-Native smart contract language";
+    homepage = "https://plankevm.org";
+    license = lib.licenses.mit;
+    mainProgram = "plank";
+    maintainers = with lib.maintainers; [
+      _0xferrous
+      hythera
+    ];
+  };
+}
