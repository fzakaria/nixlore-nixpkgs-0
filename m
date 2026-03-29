From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcdreforged: fix build
Date: Sun, 29 Mar 2026 02:43:58 +0000
Message-ID: <504572.patch.5cb52e218684@nixpkgs.nixlore.dev>
In-Reply-To: <504572@nixpkgs.nixlore.dev>
References: <504572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504572/commits/5cb52e21868458115f297228f8edbdc9129373bf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Moraxyc <i@qaq.li>
---
 pkgs/development/python-modules/mcdreforged/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
index 30991c13c275..daa168105f7b 100644
--- a/pkgs/development/python-modules/mcdreforged/default.nix
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  pythonRelaxDeps = [ "ruamel.yaml" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
