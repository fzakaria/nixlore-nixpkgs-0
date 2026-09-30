From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-actions-lock: init at 0.2.0
Date: Wed, 30 Sep 2026 12:19:08 +0000
Message-ID: <568617.patch.08de4bcce47b@nixpkgs.nixlore.dev>
In-Reply-To: <568617@nixpkgs.nixlore.dev>
References: <568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617/commits/08de4bcce47bac27b68a97e8b2ba3ad0e3d7ceef
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-actions-lock/package.nix | 66 +++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-actions-lock/package.nix

diff --git a/pkgs/by-name/gh/gh-actions-lock/package.nix b/pkgs/by-name/gh/gh-actions-lock/package.nix
new file mode 100644
index 000000000000..51addddfb833
--- /dev/null
+++ b/pkgs/by-name/gh/gh-actions-lock/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-actions-lock";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-actions-lock";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EzS0oBdWpmyOI5EEaSVSwwT2FPX3vDz+njZVjx2AtyY=";
+  };
+
+  # debug.ReadBuildInfo does not provide version information in buildGoModule.
+  # Keep the upstream "v" prefix format because the "--json" includes it.
+  postPatch = ''
+    substituteInPlace cmd/gh-actions-lock/run.go \
+      --replace-fail 'return info.Main.Version' 'return "v${finalAttrs.version}"'
+  '';
+
+  vendorHash = "sha256-3+EtwkvhN42bce978L2t1vP9t0l+zIlf4jDIteWP93A=";
+
+  ldflags = [
+    "-s"
+  ];
+
+  env.CGO_ENABLED = "0";
+
+  # Workaround for: panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
+  # ref: https://github.com/NixOS/nix/pull/1646
+  __darwinAllowLocalNetworking = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex=^v([0-9.]+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "GitHub CLI extension to lock workflow dependencies";
+    homepage = "https://github.com/github/gh-actions-lock";
+    changelog = "https://github.com/github/gh-actions-lock/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "gh-actions-lock";
+    platforms = with lib.platforms; unix ++ windows;
+  };
+})
