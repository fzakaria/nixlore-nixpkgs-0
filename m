From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiddl: init at 3.4.4
Date: Sat, 19 Sep 2026 14:40:04 +0000
Message-ID: <564947.patch.0b446d2549aa@nixpkgs.nixlore.dev>
In-Reply-To: <564947@nixpkgs.nixlore.dev>
References: <564947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564947/commits/0b446d2549aa09d909018a4d0fbcec72bc8dfc3c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddl/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ti/tiddl/package.nix

diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
new file mode 100644
index 000000000000..4f830cbd0443
--- /dev/null
+++ b/pkgs/by-name/ti/tiddl/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tiddl";
+  version = "3.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "oskvr37";
+    repo = "tiddl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wwcdGGIyBhybToHPw+6G+sMZwtJiTOHpYQpqt2MrKtE=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    aiofiles
+    aiohttp
+    m3u8
+    mutagen
+    pydantic
+    requests
+    requests-cache
+    typer
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-mock
+  ];
+
+  pythonImportsCheck = [ "tiddl" ];
+
+  meta = {
+    changelog = "https://github.com/oskvr37/tiddl/releases/tag/v${finalAttrs.version}";
+    description = "CLI app Tidal downloader that supports master quality";
+    homepage = "https://github.com/oskvr37/tiddl";
+    license = lib.licenses.asl20;
+    mainProgram = "tiddl";
+    maintainers = [ lib.maintainers.quantenzitrone ];
+  };
+})
