From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greenbone-feed-sync: init at 25.2.0
Date: Wed, 28 Jan 2026 10:55:34 +0000
Message-ID: <484689.patch.c795173960c7@nixpkgs.nixlore.dev>
In-Reply-To: <484689@nixpkgs.nixlore.dev>
References: <484689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484689/commits/c795173960c7d1e9dd3eccca278b7c68d33f9ec7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool for downloading the Greenbone Community Feed

https://github.com/greenbone/greenbone-feed-sync
---
 .../gr/greenbone-feed-sync/package.nix        | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/gr/greenbone-feed-sync/package.nix

diff --git a/pkgs/by-name/gr/greenbone-feed-sync/package.nix b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
new file mode 100644
index 000000000000..44fd72a61297
--- /dev/null
+++ b/pkgs/by-name/gr/greenbone-feed-sync/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  pkgs,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "greenbone-feed-sync";
+  version = "25.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "greenbone";
+    repo = "greenbone-feed-sync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lpbbAODk/uLg1nbSPj9Ico5/8klM5Fm5tyXeRQao7N8=";
+  };
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    rich
+    shtab
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pkgs.rsync
+    pontos
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "greenbone.feed.sync" ];
+
+  meta = {
+    description = "Tool for downloading the Greenbone Community Feed";
+    homepage = "https://github.com/greenbone/greenbone-feed-sync";
+    changelog = "https://github.com/greenbone/greenbone-feed-sync/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "greenbone-feed-sync";
+  };
+})
