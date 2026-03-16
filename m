From: "Jono" <jono@foodnotblogs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coolify-cli: init at 1.4.0
Date: Mon, 16 Mar 2026 04:20:40 +0000
Message-ID: <500295.patch.39e5e076ce15@nixpkgs.nixlore.dev>
In-Reply-To: <500295@nixpkgs.nixlore.dev>
References: <500295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500295/commits/39e5e076ce15b29d0c45ba5bd4d4ab7bd5aa79b7
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated with [Claude Code](https://claude.ai/code)
via [Happy](https://happy.engineering)

Co-Authored-By: Claude <noreply@anthropic.com>
Co-Authored-By: Happy <yesreply@happy.engineering>
---
 pkgs/by-name/co/coolify-cli/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/co/coolify-cli/package.nix

diff --git a/pkgs/by-name/co/coolify-cli/package.nix b/pkgs/by-name/co/coolify-cli/package.nix
new file mode 100644
index 000000000000..47754dfce546
--- /dev/null
+++ b/pkgs/by-name/co/coolify-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "coolify-cli";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "coollabsio";
+    repo = "coolify-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i6ikBckrKERWJ8GcgqXQ3/oU0C0TJ40UOC5WOT7zJWs=";
+  };
+
+  vendorHash = "sha256-stWvIJJDZifJBelF/5DVapGY10HAnMROJcbadqkqBIA=";
+
+  subPackages = [ "coolify" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/coollabsio/coolify-cli/internal/version.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "CLI for managing Coolify instances";
+    homepage = "https://github.com/coollabsio/coolify-cli";
+    changelog = "https://github.com/coollabsio/coolify-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jonocodes ];
+    mainProgram = "coolify";
+  };
+})
