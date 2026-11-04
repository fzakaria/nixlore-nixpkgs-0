From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmc: init at 0.3.0
Date: Wed, 04 Nov 2026 09:38:01 +0000
Message-ID: <583122.patch.dd3565ad08d4@nixpkgs.nixlore.dev>
In-Reply-To: <583122@nixpkgs.nixlore.dev>
References: <583122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583122/commits/dd3565ad08d4c9340c81ae1dfae282a4cdd6f0a8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmc/package.nix | 41 +++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/rm/rmc/package.nix

diff --git a/pkgs/by-name/rm/rmc/package.nix b/pkgs/by-name/rm/rmc/package.nix
new file mode 100644
index 000000000000..640b3954369c
--- /dev/null
+++ b/pkgs/by-name/rm/rmc/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rmc";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ricklupton";
+    repo = "rmc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9KEvKJ9D82cpLsR+yfvtd+yVp8ZPs2A9ZFFnzSfWDXg=";
+  };
+
+  # rmscene version bump
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/ricklupton/rmc/commit/2bd483657d8f0fa945b60486de093580fb9aea62.patch";
+      hash = "sha256-Wf2cGDQZa9E/AJo2xGt3oPOuBhXriD76G/0jU7/SD/I=";
+    })
+  ];
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = [
+    python3Packages.rmscene
+    python3Packages.click
+  ];
+
+  meta = {
+    description = "Command line tool for converting to/from remarkable .rm version 6 (software version 3) files.";
+    homepage = "https://github.com/ricklupton/rmc";
+    license = lib.licenses.mit;
+    mainProgram = "rmc";
+    maintainers = [ lib.maintainers.quantenzitrone ];
+  };
+})
