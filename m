From: "lubsch" <33580245+Lubsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-patina: init at 1.7.0
Date: Sat, 18 Jul 2026 21:37:09 +0000
Message-ID: <543328.patch.ab23dbc2a10b@nixpkgs.nixlore.dev>
In-Reply-To: <543328@nixpkgs.nixlore.dev>
References: <543328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543328/commits/ab23dbc2a10bba7ad66241d105c0de9d5371cdb4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df57414e817ced48bec37d483706e0c7950f8e01)
---
 pkgs/by-name/zs/zsh-patina/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-patina/package.nix

diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
new file mode 100644
index 000000000000..21c42b1b3950
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-patina/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zsh-patina";
+  version = "1.7.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "michel-kraemer";
+    repo = "zsh-patina";
+    tag = finalAttrs.version;
+    hash = "sha256-sPlIT3UHtq+5+bpfrSPPfVXTdmqjEq+6k9tPShhG7h0=";
+  };
+
+  cargoHash = "sha256-j2MwEwQhSCUCwANAxr0aZjJ9iS0cGzRRttfK8LONEpg=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    install -Dm644 LICENSE $out/share/licenses/zsh-patina/LICENSE
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd zsh-patina --zsh <($out/bin/zsh-patina completion)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Zsh syntax highlighter";
+    homepage = "https://github.com/michel-kraemer/zsh-patina";
+    changelog = "https://github.com/michel-kraemer/zsh-patina/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lubsch ];
+    platforms = lib.platforms.unix;
+    mainProgram = "zsh-patina";
+  };
+})
