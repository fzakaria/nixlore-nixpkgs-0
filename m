From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-space-program: init at 0.38.0
Date: Sat, 08 Aug 2026 10:13:07 +0000
Message-ID: <550448.patch.d53c1316ef59@nixpkgs.nixlore.dev>
In-Reply-To: <550448@nixpkgs.nixlore.dev>
References: <550448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550448/commits/d53c1316ef5979580d4f8eab3c7060e6a9cdfc61
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terminal-space-program/package.nix     | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/te/terminal-space-program/package.nix

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
new file mode 100644
index 000000000000..e043d26e3bda
--- /dev/null
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "terminal-space-program";
+  version = "0.38.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jasonfen";
+    repo = "terminal-space-program";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pOJZ0qvR97gBz85lKAOpPvnYBWiX8mETtSLFi/OYU9o=";
+  };
+
+  vendorHash = "sha256-5bhIP7It6rqOFvXRBUIP6/nGz4X+dzm3/BjVeo3nw4I=";
+
+  ldflags = [
+    "-X github.com/jasonfen/terminal-space-program/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  __darwinAllowLocalNetworking = true; # the server/multiplayer tests need local networking
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-native orbital-mechanics rocket simulator";
+    homepage = "https://terminalspaceprogram.com";
+    changelog = "https://github.com/jasonfen/terminal-space-program/blob/main/docs/version-history.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ tomasrivera ];
+    mainProgram = "terminal-space-program";
+  };
+})
