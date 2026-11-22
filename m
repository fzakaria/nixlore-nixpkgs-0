From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbuild: init at 2026.08.23
Date: Sun, 22 Nov 2026 23:55:49 +0000
Message-ID: <591913.patch.f82ffc165ad1@nixpkgs.nixlore.dev>
In-Reply-To: <591913@nixpkgs.nixlore.dev>
References: <591913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591913/commits/f82ffc165ad1022f410ddbb42f5e599e6400c18a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
