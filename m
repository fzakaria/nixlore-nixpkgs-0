From: "avivsinai" <avivsinai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bkt-bitbucket: init at 0.33.0
Date: Tue, 01 Sep 2026 11:23:19 +0000
Message-ID: <558761.patch.10dae6b9fa40@nixpkgs.nixlore.dev>
In-Reply-To: <558761@nixpkgs.nixlore.dev>
References: <558761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558761/commits/10dae6b9fa4011b702c47a6837ed3b4e0454debe
X-GitHub-Login: avivsinai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI for Bitbucket Cloud and Bitbucket Data Center (gh-equivalent),
installing the `bkt` binary. Named bkt-bitbucket because both the
`bkt` attr (subprocess caching tool) and the `bitbucket-cli` attr
(swisscom's Bitbucket Enterprise CLI) are taken by unrelated projects.

Assisted-by: Claude Code (claude-fable-5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
---
 pkgs/by-name/bk/bkt-bitbucket/package.nix | 53 +++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/bk/bkt-bitbucket/package.nix

diff --git a/pkgs/by-name/bk/bkt-bitbucket/package.nix b/pkgs/by-name/bk/bkt-bitbucket/package.nix
new file mode 100644
index 000000000000..bfa269d3652c
--- /dev/null
+++ b/pkgs/by-name/bk/bkt-bitbucket/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "bkt-bitbucket";
+  version = "0.33.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "avivsinai";
+    repo = "bitbucket-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/2PMnKaSMs18ydoBsEkjsdF+XLh1gO7sg8py3av0U1M=";
+  };
+
+  vendorHash = "sha256-JiON9OzaHPKJExoaO1WFqhw6RPQsywD4znap/6rJ4t0=";
+
+  subPackages = [ "cmd/bkt" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/avivsinai/bitbucket-cli/internal/build.versionFromLdflags=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/bkt";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for Bitbucket Cloud and Bitbucket Data Center, installing the `bkt` binary";
+    longDescription = ''
+      A gh-style command-line interface for Bitbucket Cloud and Bitbucket
+      Data Center: repositories, pull requests, branches, pipelines and more.
+      Unrelated to the `bkt` subprocess-caching tool and to swisscom's
+      bitbucket-cli.
+    '';
+    homepage = "https://github.com/avivsinai/bitbucket-cli";
+    changelog = "https://github.com/avivsinai/bitbucket-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "bkt";
+    maintainers = with lib.maintainers; [ avivsinai ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
