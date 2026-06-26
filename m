From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yocto-cooker: init at 1.5.0
Date: Fri, 26 Jun 2026 06:49:12 +0000
Message-ID: <535506.patch.783d4cee7d40@nixpkgs.nixlore.dev>
In-Reply-To: <535506@nixpkgs.nixlore.dev>
References: <535506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535506/commits/783d4cee7d40ff4b383be7f86e3a11aa104f75e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3745a9ebfc8b0782084a570efe1cb36985313eae)
---
 pkgs/by-name/yo/yocto-cooker/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/yo/yocto-cooker/package.nix

diff --git a/pkgs/by-name/yo/yocto-cooker/package.nix b/pkgs/by-name/yo/yocto-cooker/package.nix
new file mode 100644
index 000000000000..9f077b6665f9
--- /dev/null
+++ b/pkgs/by-name/yo/yocto-cooker/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "yocto-cooker";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cpb-";
+    repo = "yocto-cooker";
+    tag = finalAttrs.version;
+    hash = "sha256-h4fmpYzErOiu5M7XHuqlRUvDpXUoOC0c/HGs9a5PZNg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    jsonschema
+    urllib3
+    pyjson5
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Meta buildtool for Yocto Project based Linux embedded systems";
+    homepage = "https://github.com/cpb-/yocto-cooker";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ aiyion ];
+    mainProgram = "cooker";
+  };
+})
