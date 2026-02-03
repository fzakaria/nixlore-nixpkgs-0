From: =?utf-8?q?G=C3=BCrkan?= <gitoperations@gurkan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polysh: init at 1.0.4
Date: Tue, 03 Feb 2026 14:20:06 +0000
Message-ID: <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
In-Reply-To: <486570@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570/commits/495330d3dec4bf27e749c51ec8e405495a973eef
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polysh/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/po/polysh/package.nix

diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
new file mode 100644
index 000000000000..73dcd1b11c2a
--- /dev/null
+++ b/pkgs/by-name/po/polysh/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "polysh";
+  version = "1.0.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "innogames";
+    repo = "polysh";
+    tag = "polysh-${finalAttrs.version}";
+    hash = "sha256-fmcu3lWSV5aft+gX5QjypdK5pyfdVd0HDNekiFVdlBI=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  meta = {
+    description = "Remote shell multiplexer for executing commands on multiple hosts";
+    homepage = "https://github.com/innogames/polysh";
+    changelog = "https://github.com/innogames/polysh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ seqizz ];
+    platforms = lib.platforms.unix;
+  };
+})
