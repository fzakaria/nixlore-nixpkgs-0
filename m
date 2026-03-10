From: "Brancen Gregory" <brancengregory@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otel-tui: init at 0.7.1
Date: Tue, 10 Mar 2026 02:48:22 +0000
Message-ID: <498432.patch.34be3fbb872e@nixpkgs.nixlore.dev>
In-Reply-To: <498432@nixpkgs.nixlore.dev>
References: <498432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498432/commits/34be3fbb872eb408da4a5f1568d6c1edaf61bacf
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-tui/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ot/otel-tui/package.nix

diff --git a/pkgs/by-name/ot/otel-tui/package.nix b/pkgs/by-name/ot/otel-tui/package.nix
new file mode 100644
index 000000000000..6bdc7ff9f904
--- /dev/null
+++ b/pkgs/by-name/ot/otel-tui/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "otel-tui";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "ymtdzzz";
+    repo = "otel-tui";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+OvbBmFGyS5tpFtgn1DDxWp+LD5BAl9ojSIDGokfcRk=";
+  };
+
+  vendorHash = "sha256-7/D9FUMiCb/I3WFGiJKNsl4lUvr96+yvZ+MxzDw6Quw=";
+
+  # The project uses Go workspaces (go.work) with multiple modules.
+  # We need to use 'go work vendor' instead of 'go mod vendor' to properly
+  # vendor all workspace dependencies.
+  overrideModAttrs = _: {
+    buildPhase = ''
+      runHook preBuild
+      go work vendor
+      runHook postBuild
+    '';
+  };
+
+  # Tests require a TTY/terminal which isn't available in the build environment
+  doCheck = false;
+
+  meta = {
+    description = "Terminal OpenTelemetry viewer inspired by otel-desktop-viewer";
+    homepage = "https://github.com/ymtdzzz/otel-tui";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ brancengregory ];
+    mainProgram = "otel-tui";
+  };
+})
