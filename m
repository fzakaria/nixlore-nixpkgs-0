From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] inventree-part-import: init at 1.9.1
Date: Fri, 17 Apr 2026 02:49:40 +0000
Message-ID: <510770.patch.4611a24be932@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/4611a24be93231bf647d627337cca8b118a9735b
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/inventree-part-import/package.nix      | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/in/inventree-part-import/package.nix

diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
new file mode 100644
index 000000000000..6bce1e84c593
--- /dev/null
+++ b/pkgs/by-name/in/inventree-part-import/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python312Packages,
+  fetchPypi,
+}:
+
+python312Packages.buildPythonApplication (finalAttrs: {
+  pname = "inventree_part_import";
+  version = "1.9.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-wNokfkPgYncexFky7Q3uGGy12hgwbdrT1a1SMRND3oA=";
+  };
+
+  __structuredAttrs = true;
+
+  build-system = with python312Packages; [ hatchling ];
+
+  dependencies = with python312Packages; [
+    cutie
+    error-helper
+    fake-useragent
+    inventree
+    isocodes
+    mouser
+    platformdirs
+    pyyaml
+    requests
+    requests-oauthlib
+    tablib
+    thefuzz
+    beautifulsoup4
+    browser-cookie3
+  ];
+
+  meta = {
+    changelog = "https://github.com/30350n/inventree-part-import/releases/tag/${finalAttrs.version}";
+    description = "Automatically imports component data from suppliers into inventree";
+    homepage = "https://github.com/30350n/inventree-part-import";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chordtoll ];
+    mainProgram = "inventree-part-import";
+  };
+})
