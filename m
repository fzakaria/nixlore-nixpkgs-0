From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pratdiff: init at 1.0.0
Date: Thu, 26 Feb 2026 12:52:40 +0000
Message-ID: <494358.patch.d73095e4abf6@nixpkgs.nixlore.dev>
In-Reply-To: <494358@nixpkgs.nixlore.dev>
References: <494358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494358/commits/d73095e4abf6b0b25317455dce3ec43a415c349b
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/pr/pratdiff/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pr/pratdiff/package.nix

diff --git a/pkgs/by-name/pr/pratdiff/package.nix b/pkgs/by-name/pr/pratdiff/package.nix
new file mode 100644
index 000000000000..8d6aa85c5d39
--- /dev/null
+++ b/pkgs/by-name/pr/pratdiff/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  pratdiff,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pratdiff";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "fowles";
+    repo = "pratdiff";
+    tag = finalAttrs.version;
+    hash = "sha256-DuCCbozMXj/iboZyPoB8WQzEQREavBFkiVIBUH1GiLk=";
+  };
+
+  cargoHash = "sha256-sD6KwYLDD63YasVeyZ3tOBPm/GZz7zUOWJTyNmS4MH0=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pratdiff \
+      --bash <($out/bin/pratdiff --completions bash) \
+      --fish <($out/bin/pratdiff --completions fish) \
+      --zsh <($out/bin/pratdiff --completions zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion { package = pratdiff; };
+
+  meta = {
+    description = "Colorful diff tool based on the patience diff algorithm";
+    homepage = "https://github.com/fowles/pratdiff";
+    changelog = "https://github.com/fowles/pratdiff/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.siriobalmelli ];
+    mainProgram = "pratdiff";
+  };
+})
