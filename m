From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-validate: init at 0.6.0
Date: Tue, 30 Jun 2026 19:18:48 +0000
Message-ID: <537155.patch.c654747ed7f4@nixpkgs.nixlore.dev>
In-Reply-To: <537155@nixpkgs.nixlore.dev>
References: <537155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537155/commits/c654747ed7f4cde61749c6314875334a01333337
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gi/gitlab-ci-validate/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitlab-ci-validate/package.nix

diff --git a/pkgs/by-name/gi/gitlab-ci-validate/package.nix b/pkgs/by-name/gi/gitlab-ci-validate/package.nix
new file mode 100644
index 000000000000..7d428ed66608
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-ci-validate/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitlab-ci-validate";
+  version = "0.6.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Code0x58";
+    repo = "gitlab-ci-validate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j32knPhVio2OTATkW1Z3SMMYwl9u6Lh00Rell/knQ/0=";
+  };
+
+  vendorHash = "sha256-/+iu9SIaLtE51xcEzgA8dCp0eTAoPskp4xGlm1bsXTs=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line tool to validate .gitlab-ci.yml files";
+    homepage = "https://github.com/Code0x58/gitlab-ci-validate";
+    changelog = "https://github.com/Code0x58/gitlab-ci-validate/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "gitlab-ci-validate";
+  };
+})
