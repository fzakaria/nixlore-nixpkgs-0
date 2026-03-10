From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fastremap: unbreak tests
Date: Tue, 10 Mar 2026 18:22:41 +0000
Message-ID: <498604.patch.5d5c795c749c@nixpkgs.nixlore.dev>
In-Reply-To: <498604@nixpkgs.nixlore.dev>
References: <498604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498604/commits/5d5c795c749c729dd6320b8ef110d1bd6e24c9ed
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastremap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fastremap/default.nix b/pkgs/development/python-modules/fastremap/default.nix
index 2337bc54fc5c..be5c58e18792 100644
--- a/pkgs/development/python-modules/fastremap/default.nix
+++ b/pkgs/development/python-modules/fastremap/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  preCheck = "rm -r fastremap/";
+
   pythonImportsCheck = [
     "fastremap"
   ];
