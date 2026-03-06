From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotyping: init at 24.9.0
Date: Fri, 06 Mar 2026 21:13:02 +0000
Message-ID: <497360.patch.798add078795@nixpkgs.nixlore.dev>
In-Reply-To: <497360@nixpkgs.nixlore.dev>
References: <497360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497360/commits/798add078795c8048ca37f5501c53b432981dceb
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotyping/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/au/autotyping/package.nix

diff --git a/pkgs/by-name/au/autotyping/package.nix b/pkgs/by-name/au/autotyping/package.nix
new file mode 100644
index 000000000000..58a926e1fb02
--- /dev/null
+++ b/pkgs/by-name/au/autotyping/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "autotyping";
+  version = "24.9.0";
+  pyproject = true;
+  src = fetchFromGitHub {
+    owner = "JelleZijlstra";
+    repo = "autotyping";
+    tag = finalAttrs.version;
+    hash = "sha256-N1Wdj7GpWB6jCjP9Y7RIN7DmwzGAer9zQKABDAD0oeE=";
+  };
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+  dependencies = with python3.pkgs; [
+    libcst
+    typing-extensions
+  ];
+  pythonImportsCheck = [
+    "autotyping"
+  ];
+  meta = {
+    description = "Automatically add simple type annotations to your code";
+    homepage = "https://github.com/JelleZijlstra/autotyping";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dwoffinden ];
+    mainProgram = "autotyping";
+  };
+})
