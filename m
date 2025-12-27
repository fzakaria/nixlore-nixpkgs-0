From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpx: init at 1.2.0
Date: Sat, 27 Dec 2025 22:33:18 +0000
Message-ID: <474653.patch.b6eca048248e@nixpkgs.nixlore.dev>
In-Reply-To: <474653@nixpkgs.nixlore.dev>
References: <474653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474653/commits/b6eca048248e0760e19fba3fb2c0f5b99b877ffe
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpx/package.nix | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpx/package.nix

diff --git a/pkgs/by-name/cp/cpx/package.nix b/pkgs/by-name/cp/cpx/package.nix
new file mode 100644
index 000000000000..ffeadfc70c0b
--- /dev/null
+++ b/pkgs/by-name/cp/cpx/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  git,
+  nix-update-script,
+  versionCheckHook,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cpx";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ozacod";
+    repo = "cpx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XJ89H1qJ+tlFdbDFmyPXWcccGmw3j9qhZNFnve8KwIk=";
+  };
+
+  vendorHash = "sha256-7HPy923jn8UOl9qSmynyGacLoZfAJMwDNhGchekGiC4=";
+
+  sourceRoot = "${finalAttrs.src.name}/cpx";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ git ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd cpx \
+      --bash <($out/bin/cpx completion bash) \
+      --fish <($out/bin/cpx completion fish) \
+      --zsh <($out/bin/cpx completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo-like C++ project manager";
+    longDescription = ''
+      Batteries-included CLI for C++ that unifies the fragmented C++ ecosystem. It provides a cohesive, Cargo-like experience for managing projects, dependencies, and builds, regardless of your underlying build system.
+    '';
+    downloadPage = "https://github.com/ozacod/cpx";
+    homepage = "https://cpx-dev.vercel.app/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "cpx";
+    platforms = lib.platforms.all;
+  };
+})
