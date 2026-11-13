From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runs-on-cli: init at 3.6.2
Date: Fri, 13 Nov 2026 04:47:04 +0000
Message-ID: <587508.patch.d25b2237ddce@nixpkgs.nixlore.dev>
In-Reply-To: <587508@nixpkgs.nixlore.dev>
References: <587508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587508/commits/d25b2237ddce8928fbcf5e1972fc899c96ffb785
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runs-on-cli/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ru/runs-on-cli/package.nix

diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
new file mode 100644
index 000000000000..a28d98316902
--- /dev/null
+++ b/pkgs/by-name/ru/runs-on-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "runs-on-cli";
+  version = "3.6.2";
+
+  src = fetchFromGitHub {
+    owner = "runs-on";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mxAm2zAO7voX9gPuIcFrnk4PC5tNFeOUzW+dp8Z8c74=";
+  };
+
+  __structuredAttrs = true;
+
+  postPatch = ''
+    # Upstream bumps Go at a faster cadence than nixpkgs
+    sed -i -E 's/^(go [0-9]+\.[0-9]+)\.[0-9]+$/\1/' go.mod
+  '';
+
+  vendorHash = "sha256-8S/peKk4MjBAWz+S24Y/2hXTjQXt2c0hxfG2FOK0iXQ=";
+
+  # Test spins up an httptest server, which needs a loopback bind
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-X roc/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for RunsOn";
+    homepage = "https://github.com/runs-on/cli";
+    changelog = "https://github.com/runs-on/cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ shunueda ];
+    mainProgram = "roc";
+  };
+})
