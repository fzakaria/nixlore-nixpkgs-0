From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regex-tui: init at 0.2.0
Date: Sat, 08 Nov 2025 07:21:55 +0000
Message-ID: <459688.patch.3028f38efb53@nixpkgs.nixlore.dev>
In-Reply-To: <459688@nixpkgs.nixlore.dev>
References: <459688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459688/commits/3028f38efb536d6ed0cba051db966893806e8d4f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regex-tui/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/re/regex-tui/package.nix

diff --git a/pkgs/by-name/re/regex-tui/package.nix b/pkgs/by-name/re/regex-tui/package.nix
new file mode 100644
index 000000000000..e05f892497d3
--- /dev/null
+++ b/pkgs/by-name/re/regex-tui/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "regex-tui";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "vitor-mariano";
+    repo = "regex-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iBlvgFEjfyVL5kfI02UZ+gCLLSNMQte5xU9kcNby4GU=";
+  };
+
+  vendorHash = "sha256-eYeMY+XYHgeFF18lKXhvJV7Xp2U/1afVETbJgaMJ7t8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Visualize regular expressions right in your terminal";
+    homepage = "https://github.com/vitor-mariano/regex-tui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "regex-tui";
+  };
+})
