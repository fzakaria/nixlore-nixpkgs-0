From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actool: init at 1.3.0
Date: Wed, 18 Mar 2026 08:41:33 +0000
Message-ID: <500966.patch.310091e47f69@nixpkgs.nixlore.dev>
In-Reply-To: <500966@nixpkgs.nixlore.dev>
References: <500966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500966/commits/310091e47f69835bf442627eb6f3c60a1898a995
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actool/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ac/actool/package.nix

diff --git a/pkgs/by-name/ac/actool/package.nix b/pkgs/by-name/ac/actool/package.nix
new file mode 100644
index 000000000000..ad7511d763b9
--- /dev/null
+++ b/pkgs/by-name/ac/actool/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  icu,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "actool";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "viraptor";
+    repo = "actool";
+    tag = finalAttrs.version;
+    hash = "sha256-8v2P6Z1ZOP65M30+7dTtfXvD0dvaKYSLA9aaP2uzA7E=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+    liblzfse
+    icu
+  ];
+
+  meta = {
+    description = "Apple's actool reimplementation";
+    homepage = "https://github.com/viraptor/actool";
+    license = [ lib.licenses.mit ];
+    mainProgram = "actool";
+    maintainers = [ lib.maintainers.viraptor ];
+  };
+})
