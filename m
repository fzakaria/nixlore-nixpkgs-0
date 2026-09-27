From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] try-rs: init at 1.7.11
Date: Sun, 27 Sep 2026 12:54:57 +0000
Message-ID: <567482.patch.4e4365ef3275@nixpkgs.nixlore.dev>
In-Reply-To: <567482@nixpkgs.nixlore.dev>
References: <567482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567482/commits/4e4365ef32751027306d8693f2e4eec580b26d3a
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tassiovirginio/try-rs

Assisted-by: nix-init
---
 pkgs/by-name/tr/try-rs/package.nix | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/tr/try-rs/package.nix

diff --git a/pkgs/by-name/tr/try-rs/package.nix b/pkgs/by-name/tr/try-rs/package.nix
new file mode 100644
index 000000000000..6df84bbe5f93
--- /dev/null
+++ b/pkgs/by-name/tr/try-rs/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "try-rs";
+  version = "1.7.11";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tassiovirginio";
+    repo = "try-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7ESr9lse0QP924NVl35fzg/5zu31gY4UYL69Yv6xAKc=";
+  };
+
+  cargoHash = "sha256-kDJrszhqSdG0pdR8CNKpViv7sg/ENRf9RWhJnrevKFk=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  installPhase = ''
+    runHook preInstall
+
+    wrapProgram $out/bin/try-rs \
+      --prefix PATH ":" ${lib.makeBinPath [ git ]}
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd try-rs \
+      --bash <($out/bin/try-rs --completions bash) \
+      --fish <($out/bin/try-rs --completions fish) \
+      --zsh <($out/bin/try-rs --completions zsh) \
+      --nushell <($out/bin/try-rs --completions nu-shell)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Workspace manager for your temporary experiments";
+    homepage = "https://try-rs.org/";
+    downloadPage = "https://github.com/tassiovirginio/try-rs";
+    changelog = "https://github.com/tassiovirginio/try-rs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "try-rs";
+  };
+})
