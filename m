From: "sha1000" <sha1000@local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clerk: init at 3.4.1
Date: Wed, 14 Oct 2026 19:15:07 +0000
Message-ID: <574109.patch.9c7647bb6194@nixpkgs.nixlore.dev>
In-Reply-To: <574109@nixpkgs.nixlore.dev>
References: <574109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574109/commits/9c7647bb619466033c10a9f90de41054b9c76a49
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clerk/package.nix | 144 ++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |   2 +-
 2 files changed, 145 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/cl/clerk/package.nix

diff --git a/pkgs/by-name/cl/clerk/package.nix b/pkgs/by-name/cl/clerk/package.nix
new file mode 100644
index 000000000000..9dba42d8f6de
--- /dev/null
+++ b/pkgs/by-name/cl/clerk/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  bun,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  pname = "clerk";
+  version = "3.4.1";
+
+  src = fetchFromGitHub {
+    owner = "clerk";
+    repo = "cli";
+    tag = "v${version}";
+    hash = "sha256-CLZ7h67ltIgFbdd3ltfx20fvLjDIVPqCWIKvdI7rUIA=";
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -R node_modules $out
+      find packages -type d -name node_modules -exec cp -R --parents {} $out \;
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-qi9+OX5qoPRQ7t4S/XBDhhZvcj7+BW6LupVmkZn5oZI=";
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    bun
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${node_modules}/. .
+    chmod -R u+w node_modules
+    find packages -type d -name node_modules -exec chmod -R u+w {} + 2>/dev/null || true
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p .bun-tmp .bun-install
+    BUN_TMPDIR=$PWD/.bun-tmp \
+    BUN_INSTALL=$PWD/.bun-install \
+      bun build --compile \
+        --target=bun \
+        --minify \
+        --no-compile-autoload-dotenv \
+        --no-compile-autoload-bunfig \
+        --define CLI_VERSION='"${finalAttrs.version}"' \
+        ./packages/cli-core/src/cli.ts \
+        --outfile clerk
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 clerk $out/bin/clerk
+
+    installShellCompletion --cmd clerk \
+      --bash <($out/bin/clerk completion bash) \
+      --zsh <($out/bin/clerk completion zsh) \
+      --fish <($out/bin/clerk completion fish)
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    inherit node_modules;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "node_modules"
+      ];
+    };
+  };
+
+  meta = {
+    description = "The official Clerk CLI";
+    homepage = "https://clerk.com/docs";
+    changelog = "https://github.com/clerk/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "clerk";
+    maintainers = with lib.maintainers; [ sha1000 ];
+    platforms = bun.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c26d8f45c984..8bdb87f44379 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -571,7 +571,7 @@ mapAliases {
   claude-code-bin = warnAlias "'claude-code-bin' has been merged into 'claude-code'" claude-code; # Added 2026-04-18
   clblas = throw "'clblas' has been removed as it was unmaintained upstream"; # Added 2026-09-02
   clearlyU = clearly-u; # Added 2026-02-08
-  clerk = throw "'clerk' has been removed as the upstream repository has been archived"; # Added 2026-09-21
+  clerk-cli = clerk; # Added 2026-10-14
   cli-visualizer = throw "'cli-visualizer' has been removed as the upstream repository is gone"; # Added 2025-06-05
   cliairplay = throw "'cliairplay' has been removed because Music-Assistant switched fully to airplay-cli"; # Added 2026-07-31
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
