From: "chansuke" <moonset20@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: init at 0.9.0
Date: Thu, 29 Jan 2026 02:57:03 +0000
Message-ID: <484949.patch.7cee49a4f73d@nixpkgs.nixlore.dev>
In-Reply-To: <484949@nixpkgs.nixlore.dev>
References: <484949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484949/commits/7cee49a4f73d41678142344be9cbba09e6d02aee
X-GitHub-Login: chansuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/go/gogcli/package.nix

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
new file mode 100644
index 000000000000..4ec40a579b90
--- /dev/null
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gogcli";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "steipete";
+    repo = "gogcli";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DXRw5jf/5fC8rgwLIy5m9qkxy3zQNrUpVG5C0RV7zKM=";
+  };
+
+  vendorHash = "sha256-nig3GI7eM1XRtIoAh1qH+9PxPPGynl01dCZ2ppyhmzU=";
+
+  subPackages = [ "cmd/gog" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # integration tests require network access and Google credentials
+  checkFlags = [
+    "-skip=^TestIntegration"
+  ];
+
+  excludedPackages = [ "internal/integration" ];
+
+  meta = {
+    description = "Fast, script-friendly CLI for Google Workspace services";
+    homepage = "https://github.com/steipete/gogcli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chansuke ];
+    mainProgram = "gog";
+  };
+})
