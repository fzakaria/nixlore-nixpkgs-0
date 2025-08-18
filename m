From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lue: init at 0.1.0
Date: Mon, 18 Aug 2025 12:33:06 +0000
Message-ID: <434720.patch.c29f2cd0e97c@nixpkgs.nixlore.dev>
In-Reply-To: <434720@nixpkgs.nixlore.dev>
References: <434720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434720/commits/c29f2cd0e97c885e87e7f87f04ae3547467d0181
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lue/package.nix | 51 +++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/lu/lue/package.nix

diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
new file mode 100644
index 000000000000..9f8380305a14
--- /dev/null
+++ b/pkgs/by-name/lu/lue/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lue";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "superstarryeyes";
+    repo = "lue";
+    tag = "v${version}";
+    hash = "sha256-YricCgY/Zi14Xh1fiNrLKy+Cn/R1gO3wnvnqVK75Ths=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    edge-tts
+    markdown
+    platformdirs
+    pymupdf
+    python-docx
+    rich
+    striprtf
+  ];
+
+  optional-dependencies = with python3.pkgs; {
+    kokoro = [
+      huggingface-hub
+      kokoro
+      soundfile
+    ];
+  };
+
+  pythonImportsCheck = [ "lue" ];
+
+  meta = {
+    description = "Terminal eBook Reader with Text-to-Speech";
+    homepage = "https://github.com/superstarryeyes/lue";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "lue";
+  };
+}
