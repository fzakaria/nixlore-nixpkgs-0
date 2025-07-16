From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] issue2md: init at 1.0.0
Date: Wed, 16 Jul 2025 20:24:12 +0000
Message-ID: <425902.patch.3b5dd453e1d1@nixpkgs.nixlore.dev>
In-Reply-To: <425902@nixpkgs.nixlore.dev>
References: <425902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425902/commits/3b5dd453e1d15f0930449c6fd0653dba0f8a9072
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/issue2md/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/is/issue2md/package.nix

diff --git a/pkgs/by-name/is/issue2md/package.nix b/pkgs/by-name/is/issue2md/package.nix
new file mode 100644
index 000000000000..1333d2d936e8
--- /dev/null
+++ b/pkgs/by-name/is/issue2md/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "issue2md";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "bigwhite";
+    repo = "issue2md";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QBEHjFu+YWHPeSZSQT1lzTNSIyLQYXEIi+XopdHN710=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "CLI tool to convert GitHub issue into Markdown file";
+    homepage = "https://github.com/bigwhite/issue2md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "issue2md";
+  };
+})
