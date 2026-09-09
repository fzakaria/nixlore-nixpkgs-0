From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depot-cli: init at 2.101.73
Date: Wed, 09 Sep 2026 17:30:54 +0000
Message-ID: <561674.patch.1eeeb3075722@nixpkgs.nixlore.dev>
In-Reply-To: <561674@nixpkgs.nixlore.dev>
References: <561674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561674/commits/1eeeb3075722fbb244cc7a206aab3ff3b9894e51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: github.com/depot/cli

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 19fd1ec1389f2fc52558ad349f9aa5217685714d)
---
 pkgs/by-name/de/depot-cli/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/de/depot-cli/package.nix

diff --git a/pkgs/by-name/de/depot-cli/package.nix b/pkgs/by-name/de/depot-cli/package.nix
new file mode 100644
index 000000000000..7b23bb76adde
--- /dev/null
+++ b/pkgs/by-name/de/depot-cli/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  gitMinimal,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "depot-cli";
+  version = "2.101.73";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "depot";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7nUA8NW+hy79x3u+WTISkNLCeIlrYux5ZBmwlPpq+/w=";
+  };
+
+  vendorHash = "sha256-/EcczS/e8vQiCOXaA2J2yY5xM9ymIt1LEObDnC0O1Rc=";
+
+  ldflags = [
+    "-s"
+    # https://github.com/depot/cli/blob/0b6ec9863dd8cbaab85f6be0b29b59057c4f8008/.github/workflows/ci.yml#L164
+    "-X github.com/depot/cli/internal/build.Version=${finalAttrs.version}"
+    "-X github.com/depot/cli/internal/build.Date=1970-01-01T00:00:00Z"
+    "-X github.com/depot/cli/internal/build.SentryEnvironment=release"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd depot \
+      --bash <($out/bin/depot completion bash) \
+      --fish <($out/bin/depot completion fish) \
+      --zsh <($out/bin/depot completion zsh)
+  '';
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Official CLI for the Depot Docker image builder";
+    homepage = "https://github.com/depot/cli";
+    changelog = "https://github.com/depot/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+    mainProgram = "depot";
+  };
+})
