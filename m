From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfw: init at 0.0.9
Date: Tue, 20 Oct 2026 09:57:44 +0000
Message-ID: <576320.patch.7d99044f7635@nixpkgs.nixlore.dev>
In-Reply-To: <576320@nixpkgs.nixlore.dev>
References: <576320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576320/commits/7d99044f7635390896b6892f060208a369a53af1
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi (Claude Opus 5.5)
---
 pkgs/by-name/pf/pfw/package.nix | 63 +++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pf/pfw/package.nix

diff --git a/pkgs/by-name/pf/pfw/package.nix b/pkgs/by-name/pf/pfw/package.nix
new file mode 100644
index 000000000000..588ac6e91970
--- /dev/null
+++ b/pkgs/by-name/pf/pfw/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  swift,
+  swiftpm,
+  fetchSwiftPMDeps,
+  apple-sdk_15,
+  darwinMinVersionHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pfw";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "pointfreeco";
+    repo = "pfw";
+    tag = finalAttrs.version;
+    hash = "sha256-BVgWLK1K9g9sQlZGkDkDVFNDsSlW6Ab8DCQCXSAGpzY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  buildInputs = [
+    apple-sdk_15
+    (darwinMinVersionHook "15.0")
+  ];
+
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-89BAnL+CTZtVEYqk6EXTgtpsF/LwunnY4wOkbAjwmhs=";
+  };
+
+  swiftpmFlags = [
+    "--product"
+    "pfw"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D "$(swiftpmBinPath)/pfw" "$out/bin/pfw"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI for managing Point-Free Way skills";
+    homepage = "https://github.com/pointfreeco/pfw";
+    changelog = "https://github.com/pointfreeco/pfw/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shgew ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "pfw";
+  };
+})
