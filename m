From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xurl: init at 1.3.4
Date: Fri, 09 Oct 2026 11:48:18 +0000
Message-ID: <572099.patch.109b93e86379@nixpkgs.nixlore.dev>
In-Reply-To: <572099@nixpkgs.nixlore.dev>
References: <572099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572099/commits/109b93e86379671c515939c8ec1662865d563c48
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xu/xurl/chat-xdk.nix | 56 +++++++++++++++++++
 pkgs/by-name/xu/xurl/package.nix  | 89 +++++++++++++++++++++++++++++++
 2 files changed, 145 insertions(+)
 create mode 100644 pkgs/by-name/xu/xurl/chat-xdk.nix
 create mode 100644 pkgs/by-name/xu/xurl/package.nix

diff --git a/pkgs/by-name/xu/xurl/chat-xdk.nix b/pkgs/by-name/xu/xurl/chat-xdk.nix
new file mode 100644
index 000000000000..022d0a9ec39f
--- /dev/null
+++ b/pkgs/by-name/xu/xurl/chat-xdk.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+let
+  juicebox-sdk = fetchFromGitHub {
+    owner = "juicebox-systems";
+    repo = "juicebox-sdk";
+    tag = "0.3.4";
+    hash = "sha256-WkrIoISdVO+JglX/F3e9bjwGJkufkryHGUIZHUjsFiM=";
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "chat-xdk-go";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "xdevplatform";
+    repo = "chat-xdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3EDYum1ASDEFlAK9QVzmmlvNDBFcrxd0y5MIVHuiRkg=";
+  };
+
+  cargoHash = "sha256-lUXTxMGSj5Yd5L3DIFMpK1P4QgzQYEmQTOaWwY5UjU8=";
+
+  postPatch = ''
+    rm -r go/chatxdk/libs
+    substituteInPlace Cargo.toml \
+      --replace-fail '../juicebox-sdk/rust/sdk' '${juicebox-sdk}/rust/sdk'
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "chat-xdk-go"
+  ];
+
+  cargoTestFlags = [
+    "-p"
+    "chat-xdk-core"
+    "-p"
+    "chat-xdk-go"
+  ];
+
+  postInstall = ''
+    install -Dm644 go/chatxdk/include/chat_xdk.h $out/include/chat_xdk.h
+  '';
+
+  meta = {
+    description = "Native XChat encryption library for Go";
+    homepage = "https://github.com/xdevplatform/chat-xdk";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tensor5 ];
+  };
+})
diff --git a/pkgs/by-name/xu/xurl/package.nix b/pkgs/by-name/xu/xurl/package.nix
new file mode 100644
index 000000000000..9aa7729eb50a
--- /dev/null
+++ b/pkgs/by-name/xu/xurl/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  chat-xdk = callPackage ./chat-xdk.nix { };
+in
+buildGoModule (finalAttrs: {
+  pname = "xurl";
+  version = "1.3.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xdevplatform";
+    repo = "xurl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N7I+qgdsLtHd30PiEc39iY9jjJd2LuRpVH5UUF8LH1A=";
+  };
+
+  vendorHash = "sha256-3yUZZYHcDpCaK55uiVw4X9mxvda9iL+XwPpSXheKOSc=";
+
+  # Link the XChat bindings against the library built from source.
+  modPostBuild = ''
+    rm -rf vendor/github.com/xdevplatform/chat-xdk/go/chatxdk/libs
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [ chat-xdk ];
+
+  env = {
+    CGO_ENABLED = 1;
+    # Avoid retaining unused libraries requested by CGO.
+    NIX_LDFLAGS_BEFORE = lib.optionalString stdenv.hostPlatform.isLinux "--as-needed";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/xdevplatform/xurl/version.Version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = ''
+    # Upstream tests expect the development version in the User-Agent.
+    unset ldflags
+  '';
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$GOPATH/bin/${finalAttrs.meta.mainProgram}"
+        else
+          lib.getExe buildPackages.xurl;
+    in
+    ''
+      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "A curl-like CLI Tool for the X API";
+    homepage = "https://github.com/xdevplatform/xurl";
+    changelog = "https://github.com/xdevplatform/xurl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tensor5 ];
+    mainProgram = "xurl";
+    platforms = lib.platforms.linux;
+  };
+})
