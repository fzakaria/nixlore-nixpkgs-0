From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.files-to-prompt: Fix build
Date: Tue, 04 Nov 2025 12:02:18 +0000
Message-ID: <458441.patch.b337d6e74d14@nixpkgs.nixlore.dev>
In-Reply-To: <458441@nixpkgs.nixlore.dev>
References: <458441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458441/commits/b337d6e74d1414bf208cdec6520305aa5d8b6ea9
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable a test that fails with latest Click version.
---
 pkgs/development/python-modules/files-to-prompt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/files-to-prompt/default.nix b/pkgs/development/python-modules/files-to-prompt/default.nix
index f4392672429a..29d6fc79c16d 100644
--- a/pkgs/development/python-modules/files-to-prompt/default.nix
+++ b/pkgs/development/python-modules/files-to-prompt/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  disabledTests = [ "test_binary_file_warning" ];
+
   versionCheckProgramArg = "--version";
 
   meta = {
