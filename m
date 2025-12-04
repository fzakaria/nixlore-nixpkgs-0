From: "not a cow" <agielow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geode-cli: init at 3.9.0
Date: Thu, 04 Dec 2025 01:58:02 +0000
Message-ID: <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
In-Reply-To: <467688@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688/commits/544eec70d500377ba3576c3d50405c89a8f8fe65
X-GitHub-Login: not-a-cowfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geode-cli/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ge/geode-cli/package.nix

diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
new file mode 100644
index 000000000000..6be7eb21de0d
--- /dev/null
+++ b/pkgs/by-name/ge/geode-cli/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  openssl,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "geode-cli";
+  version = "3.9.0";
+
+  geode = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/geode${stdenv.hostPlatform.extensions.executable}";
+
+  src = fetchFromGitHub {
+    owner = "geode-sdk";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mRvN5kp2AtOSQDPWjk3DBhWgMPXzuATjdu+CPGDHY3E=";
+  };
+
+  cargoHash = "sha256-gfJXXRv0jofwjf/pmrIOD7CWQk1b/xecAW8ptTC9K6k=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  postFixup = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    installShellCompletion --cmd geode \
+      --fish <(${finalAttrs.geode} completions fish) \
+      --bash <(${finalAttrs.geode} completions bash) \
+      --zsh <(${finalAttrs.geode} completions zsh) \
+      --nushell <(${finalAttrs.geode} completions nushell)
+
+    installManPage --name geode.1 <(${finalAttrs.geode} generate-manpage)
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Command-line utilities for working with geode";
+    homepage = "https://github.com/geode-sdk/cli";
+    changelog = "https://github.com/geode-sdk/cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ not-a-cowfr ];
+    mainProgram = "geode";
+  };
+})
