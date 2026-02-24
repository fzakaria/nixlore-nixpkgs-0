From: "Gustlik501" <sevcnikar.gregor2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: init at 0.11.0
Date: Tue, 24 Feb 2026 23:29:32 +0000
Message-ID: <493842.patch.479dde79d94f@nixpkgs.nixlore.dev>
In-Reply-To: <493842@nixpkgs.nixlore.dev>
References: <493842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493842/commits/479dde79d94f44ac74476ddfc0c9ddb51eef2999
X-GitHub-Login: Gustlik501
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/go/gogcli/package.nix

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
new file mode 100644
index 000000000000..4a33a67cb6c1
--- /dev/null
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gogcli";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "steipete";
+    repo = "gogcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hJU40ysjRx4p9SWGmbhhpToYCpk3DcMAWCnKqxHRmh0=";
+  };
+
+  vendorHash = "sha256-WGRlv3UsK3SVBQySD7uZ8+FiRl03p0rzjBm9Se1iITs=";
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
+  meta = {
+    description = "Google Workspace CLI for Gmail, Calendar, Drive, Contacts, Sheets, and Docs";
+    homepage = "https://github.com/steipete/gogcli";
+    changelog = "https://github.com/steipete/gogcli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "gog";
+  };
+})
