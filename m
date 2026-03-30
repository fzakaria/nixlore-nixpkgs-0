From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] affected: init at 1.0.0
Date: Mon, 30 Mar 2026 18:31:13 +0000
Message-ID: <505068.patch.48a22735bd18@nixpkgs.nixlore.dev>
In-Reply-To: <505068@nixpkgs.nixlore.dev>
References: <505068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505068/commits/48a22735bd1878f20c758fffe50060dddc75c24f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affected/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/af/affected/package.nix

diff --git a/pkgs/by-name/af/affected/package.nix b/pkgs/by-name/af/affected/package.nix
new file mode 100644
index 000000000000..ca3397281ce7
--- /dev/null
+++ b/pkgs/by-name/af/affected/package.nix
@@ -0,0 +1,75 @@
+{
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  lib,
+  libgit2,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "affected";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Rani367";
+    repo = "affected";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dRf1SMCIqRm4loIosakb0YO9vAe6rpAPKNdVYWvFKYA=";
+  };
+
+  cargoHash = "sha256-POXMKm2RHXdlUZbj0ESv9JWlhBQWUrnukxa7KhzIRt4=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+    zlib
+  ];
+
+  env = {
+    LIBGIT2_NO_VENDOR = 1;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd affected \
+      --bash <("$out/bin/affected" completions bash) \
+      --fish <("$out/bin/affected" completions fish) \
+      --zsh <("$out/bin/affected" completions zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/Rani367/affected/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Detect affected packages and run only what matters";
+    longDescription = ''
+      Standalone, language-agnostic CLI that detects which packages in
+      your monorepo are affected by git changes, then runs tests,
+      lints, builds, or any command on only those packages.  No
+      framework, no config files, no lock-in.
+    '';
+    homepage = "https://github.com/Rani367/affected";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "affected";
+  };
+})
