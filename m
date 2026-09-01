From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-mob: init at 1.9.3
Date: Tue, 01 Sep 2026 13:15:46 +0000
Message-ID: <558791.patch.cb1e5a3110de@nixpkgs.nixlore.dev>
In-Reply-To: <558791@nixpkgs.nixlore.dev>
References: <558791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558791/commits/cb1e5a3110de7fcd611dffd5bec6b712cd7a9e14
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/git-mob/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-mob/package.nix

diff --git a/pkgs/by-name/gi/git-mob/package.nix b/pkgs/by-name/gi/git-mob/package.nix
new file mode 100644
index 000000000000..e37a5aa25fa6
--- /dev/null
+++ b/pkgs/by-name/gi/git-mob/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "git-mob";
+  version = "1.9.3";
+
+  src = fetchFromGitHub {
+    owner = "mubashwer";
+    repo = "git-mob";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0NSGObflI1iiRp/lVkD8RhUKS+He1ERAZUHxcU0EI8M=";
+  };
+
+  cargoHash = "sha256-0+JASgFPO7gbIeJmPskPSirMec89qSoa0461SuIxwNA=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ git ];
+
+  checkFlags = [
+    "--skip=helpers::tests::test_execute_failure"
+    "--skip=helpers::tests::test_execute_success"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/git-mob \
+      --prefix PATH : "${lib.makeBinPath [ git ]}"
+  '';
+
+  meta = {
+    description = "CLI tool to help you automatically add Co-authored-by trailers to git commits during pair/mob programming";
+    homepage = "https://github.com/mubashwer/git-mob";
+    changelog = "https://github.com/mubashwer/git-mob/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+  };
+})
