From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.markitdown: relax dependency on magika
Date: Wed, 05 Nov 2025 20:20:39 +0000
Message-ID: <458927.patch.72f6705f494d@nixpkgs.nixlore.dev>
In-Reply-To: <458927@nixpkgs.nixlore.dev>
References: <458927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458927/commits/72f6705f494dd6cb5a90b14d53e5896da27ca452
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markitdown/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index e48baad32d93..c56cc737fe4e 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -68,6 +68,8 @@ buildPythonPackage rec {
     youtube-transcript-api
   ];
 
+  pythonRelaxDeps = [ "magika" ];
+
   pythonImportsCheck = [ "markitdown" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -86,6 +88,6 @@ buildPythonPackage rec {
     description = "Python tool for converting files and office documents to Markdown";
     homepage = "https://github.com/microsoft/markitdown";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sarahec];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
 }
