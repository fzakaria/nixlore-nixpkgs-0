From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] n8n-nodes-carbonejs: init at 1.2.0
Date: Wed, 28 Jan 2026 00:01:33 +0000
Message-ID: <484577.patch.bff7083ad046@nixpkgs.nixlore.dev>
In-Reply-To: <484577@nixpkgs.nixlore.dev>
References: <484577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484577/commits/bff7083ad0465d0b8e112bebb7727efdaf56f586
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../n8/n8n-nodes-carbonejs/package.nix        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix

diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
new file mode 100644
index 000000000000..c9dc1583a13a
--- /dev/null
+++ b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "n8n-nodes-carbonejs";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jreyesr";
+    repo = "n8n-nodes-carbonejs";
+    tag = "v${version}";
+    hash = "sha256-Dvl+Kc04i+hQ8rciT7n3oS4rtgke+HEqUszJnQa7UA0=";
+  };
+
+  npmDepsHash = "sha256-3VwejuSFGvJWNsitLKfVVpB8GnkTrrf/LLobNCpy8gU=";
+
+  meta = {
+    description = "n8n community node for rendering Word templates using Carbone.js";
+    homepage = "https://github.com/jreyesr/n8n-nodes-carbonejs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sweenu ];
+  };
+}
