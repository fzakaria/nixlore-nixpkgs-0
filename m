From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] python3Packages.llm-tools-sqlite: disable the only test due to a broken comparison
Date: Thu, 17 Sep 2026 21:42:36 +0000
Message-ID: <564353.patch.1eec0b040a4a@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/1eec0b040a4ab2ef6b96fd4da901e40fbadd2a15
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-tools-sqlite/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/llm-tools-sqlite/default.nix b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
index 11ae7b29cb1f..a573c10eb54f 100644
--- a/pkgs/development/python-modules/llm-tools-sqlite/default.nix
+++ b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # There's only one test and it's failing due to a bad comparison
+  # https://github.com/simonw/llm-tools-sqlite/issues/4
+  doCheck = false;
+
   pythonImportsCheck = [ "llm_tools_sqlite" ];
 
   passthru.tests = llm.mkPluginTest llm-tools-sqlite;
