From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] entire: init at 0.4.4
Date: Mon, 16 Feb 2026 09:01:05 +0000
Message-ID: <490977.patch.207c0251a570@nixpkgs.nixlore.dev>
In-Reply-To: <490977@nixpkgs.nixlore.dev>
References: <490977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490977/commits/207c0251a57028bf3e1531a5df5d2b99e2cef383
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/en/entire/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/en/entire/package.nix

diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
new file mode 100644
index 000000000000..0caa4d3595fc
--- /dev/null
+++ b/pkgs/by-name/en/entire/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  git,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "entire";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "entireio";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6/TsSmJ0z72Ta5ZihO06uV4Mik+fFpm8eCa7d5zlq24=";
+  };
+
+  vendorHash = "sha256-rh2VhdwNT5XJYCVjj8tnoY7cacEhc/kcxi0NHYFPYO8=";
+
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail "go 1.25.6" "go 1.25.5"
+  '';
+
+  subPackages = [ "cmd/entire" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ git ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd entire \
+      --bash <($out/bin/entire completion bash) \
+      --fish <($out/bin/entire completion fish) \
+      --zsh <($out/bin/entire completion zsh)
+  '';
+
+  meta = {
+    description = "CLI tool that captures AI agent sessions alongside git commits";
+    longDescription = ''
+      Entire hooks into your git workflow to capture AI agent sessions on every
+      push. Sessions are indexed alongside commits, creating a searchable record
+      of how code was written in your repo.
+    '';
+    homepage = "https://github.com/entireio/cli";
+    changelog = "https://github.com/entireio/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sheeeng ];
+    mainProgram = "entire";
+  };
+})
