From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix.plugins.dbevent: migrate from dbvat; init at 1.0.0
Date: Sun, 19 Apr 2026 21:33:38 +0000
Message-ID: <511571.patch.26fa4d8ae2fd@nixpkgs.nixlore.dev>
In-Reply-To: <511571@nixpkgs.nixlore.dev>
References: <511571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511571/commits/26fa4d8ae2fd742a39e3217cd80242c46267c476
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old plugin was archived in 2025-11 and this is the replacement.
---
 .../pr/pretix/plugins/dbevent/package.nix     | 41 +++++++++++++++++++
 .../pr/pretix/plugins/dbvat/package.nix       | 38 -----------------
 2 files changed, 41 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/dbevent/package.nix
 delete mode 100644 pkgs/by-name/pr/pretix/plugins/dbvat/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/dbevent/package.nix b/pkgs/by-name/pr/pretix/plugins/dbevent/package.nix
new file mode 100644
index 000000000000..bb7729a6f712
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/dbevent/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-dbevent";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-dbevent";
+    rev = "v${version}";
+    hash = "sha256-1WUTunDeRh0+hPOF/uLcPmRlUlHAOhOqeoYQNYv0ZLI=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_dbevent"
+  ];
+
+  meta = {
+    description = "Advertise the DB Event Offers for discounted and sustainable train travel to your attendees";
+    homepage = "https://github.com/pretix/pretix-dbevent";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      e1mo
+      hexa
+    ];
+  };
+}
diff --git a/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix b/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix
deleted file mode 100644
index e0106872e280..000000000000
--- a/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pretix-plugin-build,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pretix-dbvat";
-  version = "1.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pretix";
-    repo = "pretix-dbvat";
-    rev = "v${version}";
-    hash = "sha256-yAKqB0G2WyGqGogAxv8fI34gO6Wl/50sY/5rvWYH4Ho=";
-  };
-
-  build-system = [
-    pretix-plugin-build
-    setuptools
-  ];
-
-  doCheck = false; # no tests
-
-  pythonImportsCheck = [
-    "pretix_dbvat"
-  ];
-
-  meta = {
-    description = "Plugin for using Deutsche Bahn (DB) Event Discount (Veranstaltungsrabatt)";
-    homepage = "https://github.com/pretix/pretix-dbvat";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ e1mo ];
-  };
-}
