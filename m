From: "Robin Heggelund Hansen" <git@heghan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gren-format: 1.2.0
Date: Wed, 26 Aug 2026 13:39:37 +0000
Message-ID: <556737.patch.b8d50f73c0d4@nixpkgs.nixlore.dev>
In-Reply-To: <556737@nixpkgs.nixlore.dev>
References: <556737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556737/commits/b8d50f73c0d4c78e700d9139fdd0f034b29958dd
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gren-format/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gr/gren-format/package.nix

diff --git a/pkgs/by-name/gr/gren-format/package.nix b/pkgs/by-name/gr/gren-format/package.nix
new file mode 100644
index 000000000000..63bd7ad3da7b
--- /dev/null
+++ b/pkgs/by-name/gr/gren-format/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  gren,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gren-format";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "gilramir";
+    repo = "gren-format";
+    tag = finalAttrs.version;
+    hash = "sha256-SQccMccXfWCcD3Y6S/7NHyRtxwBh438KketWYtqSvhM=";
+  };
+
+  buildInputs = [
+    nodejs
+  ];
+
+  nativeBuildInputs = [
+    gren
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./build.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 app $out/bin/gren-format
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/gren-format";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A code formatter for the Gren programming language";
+    homepage = "https://github.com/gilramir/gren-format";
+    license = lib.licenses.bsd3;
+    mainProgram = "gren-format";
+    maintainers = with lib.maintainers; [
+      robinheghan
+    ];
+  };
+})
