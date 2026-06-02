From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] matridge: init at 0.4.0
Date: Tue, 02 Jun 2026 19:31:10 +0000
Message-ID: <527267.patch.8d33c4705a81@nixpkgs.nixlore.dev>
In-Reply-To: <527267@nixpkgs.nixlore.dev>
References: <527267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527267/commits/8d33c4705a81dd8eeea95931a90742991aa8515d
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matridge/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ma/matridge/package.nix

diff --git a/pkgs/by-name/ma/matridge/package.nix b/pkgs/by-name/ma/matridge/package.nix
new file mode 100644
index 000000000000..1d36e34764d1
--- /dev/null
+++ b/pkgs/by-name/ma/matridge/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromCodeberg,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "matridge";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "slidge";
+    repo = "matridge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OOyAMIsTEesuBdY35UTWru5mPkIKgeX8BZvpfz8PHbM=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    (matrix-nio.override { withOlm = true; })
+    beautifulsoup4
+    async-lru
+    slidge-style-parser
+    slidge
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  meta = {
+    changelog = "https://codeberg.org/slidge/matridge/releases/tag/${finalAttrs.src.tag}";
+    description = "Matrix to XMPP gateway";
+    homepage = "https://slidge.im/docs/matridge/main/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.all;
+    mainProgram = "matridge";
+  };
+})
