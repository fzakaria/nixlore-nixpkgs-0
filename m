From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completor: init at 0.2.0
Date: Tue, 29 Sep 2026 12:44:26 +0000
Message-ID: <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
In-Reply-To: <568244@nixpkgs.nixlore.dev>
References: <568244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568244/commits/52c084fbbd6242bfe2233e964e6ccf06a5917f5d
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-completor/package.nix | 84 ++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ba/bash-completor/package.nix

diff --git a/pkgs/by-name/ba/bash-completor/package.nix b/pkgs/by-name/ba/bash-completor/package.nix
new file mode 100644
index 000000000000..59cbf011aace
--- /dev/null
+++ b/pkgs/by-name/ba/bash-completor/package.nix
@@ -0,0 +1,84 @@
+{
+  bashInteractive,
+  coreutils,
+  fetchFromGitHub,
+  gnused,
+  installShellFiles,
+  lib,
+  makeWrapper,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bash-completor";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "adoyle-h";
+    repo = "bash-completor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nE+UPjDglFEPXyKZk1cs22eUaUxnWEjikMKcku4Pmy0=";
+  };
+
+  postPatch = ''
+    patchShebangs --build tools/build-dist
+  '';
+
+  nativeBuildInputs = [
+    bashInteractive
+    installShellFiles
+    makeWrapper
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    make VERSION=v${finalAttrs.version} dist/bash-completor
+    patchShebangs --build dist/bash-completor
+
+    make dist/bash-completor.completion.bash
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 dist/bash-completor -t $out/bin
+    installShellCompletion --name bash-completor.bash dist/bash-completor.completion.bash
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/bash-completor --prefix PATH : ${
+      lib.makeBinPath [
+        coreutils
+        gnused
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Create bash completion scripts in a declarative way";
+    homepage = "https://github.com/adoyle-h/bash-completor";
+    changelog = "https://github.com/adoyle-h/bash-completor/blob/v${finalAttrs.version}/CHANGELOG.md#v${finalAttrs.version}";
+    mainProgram = "bash-completor";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ nicknb ];
+  };
+})
