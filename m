From: "Yusuf Raji" <raji.yusuf234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmtron: init at 0.6.0
Date: Sun, 09 Aug 2026 15:38:13 +0000
Message-ID: <550833.patch.d3b960f42b72@nixpkgs.nixlore.dev>
In-Reply-To: <550833@nixpkgs.nixlore.dev>
References: <550833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550833/commits/d3b960f42b729dad4641eee25f93182ad029f084
X-GitHub-Login: yusufraji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fm/fmtron/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmtron/package.nix

diff --git a/pkgs/by-name/fm/fmtron/package.nix b/pkgs/by-name/fm/fmtron/package.nix
new file mode 100644
index 000000000000..bbdabe76043a
--- /dev/null
+++ b/pkgs/by-name/fm/fmtron/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fmtron";
+  version = "0.6.0";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-yXDB/fN4cqGy+LNPOcgovZpyH1Z+B339iHuGywIgU9g=";
+  };
+
+  cargoHash = "sha256-/DFE5MqLBBMqsq/fSYGf3Sk4yJaSZRyvDCIuDthDeO8=";
+
+  meta = {
+    description = "CLI tool to format RON files";
+    homepage = "https://github.com/barafael/fmtron";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ yusufraji ];
+    mainProgram = "fmtron";
+  };
+})
