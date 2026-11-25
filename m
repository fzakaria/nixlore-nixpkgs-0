From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbuild: init at 2026.08.23
Date: Wed, 25 Nov 2026 06:05:13 +0000
Message-ID: <592844.patch.54880429cc24@nixpkgs.nixlore.dev>
In-Reply-To: <592844@nixpkgs.nixlore.dev>
References: <592844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592844/commits/54880429cc2427cbbdb5beb7c752c5bfb1f2a466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f82ffc165ad1022f410ddbb42f5e599e6400c18a)
---
 pkgs/by-name/mb/mbuild/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/mb/mbuild/package.nix

diff --git a/pkgs/by-name/mb/mbuild/package.nix b/pkgs/by-name/mb/mbuild/package.nix
new file mode 100644
index 000000000000..3eede829950e
--- /dev/null
+++ b/pkgs/by-name/mb/mbuild/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  gitUpdater,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mbuild";
+  version = "2026.08.23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "intelxed";
+    repo = "mbuild";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-neccoffjGqXaund9QVo8CeI3QPn/ZB/EPLVZCN/wWTY=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Python-based build system used for building XED";
+    homepage = "https://github.com/intelxed/mbuild";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+  };
+})
