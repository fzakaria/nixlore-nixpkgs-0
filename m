From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.viser: exclude pre-commit from checkInputs
Date: Wed, 29 Apr 2026 22:59:58 +0000
Message-ID: <514883.patch.6f4e7e74f584@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/6f4e7e74f58453d7a86ebefac18532268f90936e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <140964+pbsds@users.noreply.github.com>
---
 pkgs/development/python-modules/viser/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 617746916f31..19c4859c4126 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -142,7 +142,8 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  checkInputs = finalAttrs.passthru.optional-dependencies.dev;
+  # adding pre-commit here break PYTHONPATH in 3.14
+  checkInputs = lib.filter (p: p.pname != "pre-commit") finalAttrs.passthru.optional-dependencies.dev;
 
   env = {
     PLAYWRIGHT_BROWSERS_PATH = playwright-driver.browsers;
