From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.python-melcloud: 0.1.0 -> 0.1.2
Date: Sat, 11 Oct 2025 03:57:01 +0000
Message-ID: <450890.patch.7e518c783dc9@nixpkgs.nixlore.dev>
In-Reply-To: <450890@nixpkgs.nixlore.dev>
References: <450890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450890/commits/7e518c783dc9a8f46ece3089b7f1a82ac2edec86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erwindouna/python-melcloud/compare/0.1.0...0.1.2

Changelog: https://github.com/erwindouna/python-melcloud/blob/0.1.2/CHANGELOG.md
---
 .../python-modules/python-melcloud/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-melcloud/default.nix b/pkgs/development/python-modules/python-melcloud/default.nix
index d035efcef944..1c90472cedfd 100644
--- a/pkgs/development/python-modules/python-melcloud/default.nix
+++ b/pkgs/development/python-modules/python-melcloud/default.nix
@@ -15,16 +15,21 @@
 
 buildPythonPackage rec {
   pname = "python-melcloud";
-  version = "0.1.0";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "python-melcloud";
     tag = version;
-    hash = "sha256-1WFE8k16aDIp1S/WDHXVdUtQmISEoE8yQAn9nndmQWs=";
+    hash = "sha256-ccc6mIYWZEBENbmkbAZ0cFXJFhFNBjXoU/VDe+ETgoQ=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry-core>=1.5,<2.0" poetry-core
+  '';
+
   build-system = [ poetry-core ];
 
   pythonRemoveDeps = [
