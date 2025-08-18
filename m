From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lue: init at 0.3.1
Date: Mon, 18 Aug 2025 12:44:58 +0000
Message-ID: <434726.patch.a42dbf2fa4fe@nixpkgs.nixlore.dev>
In-Reply-To: <434726@nixpkgs.nixlore.dev>
References: <434726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434726/commits/a42dbf2fa4fec0c3743c06fcd5f21d3e1a32ea49
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lue/package.nix | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/lu/lue/package.nix

diff --git a/pkgs/by-name/lu/lue/package.nix b/pkgs/by-name/lu/lue/package.nix
new file mode 100644
index 000000000000..00eb2b307903
--- /dev/null
+++ b/pkgs/by-name/lu/lue/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  ffmpeg,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lue";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "superstarryeyes";
+    repo = "lue";
+    tag = "v${version}";
+    hash = "sha256-D1y7nu3WIsnShy2ruyF06iVusD8leuaAUi0M8I1hVqQ=";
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
+  makeWrapperArgs = [ "--prefix PATH :${lib.makeBinPath [ ffmpeg ]}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal eBook Reader with Text-to-Speech";
+    homepage = "https://github.com/superstarryeyes/lue";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "lue";
+  };
+}
