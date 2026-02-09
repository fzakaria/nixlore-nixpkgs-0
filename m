From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/51] python3Modules.pijuice: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:10 +0000
Message-ID: <488870.patch.4cede912a2e1@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/4cede912a2e17eb78485faf90b4577a91e2d7f60
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pijuice/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
index 807bf334e24b..2baad57e2384 100644
--- a/pkgs/development/python-modules/pijuice/default.nix
+++ b/pkgs/development/python-modules/pijuice/default.nix
@@ -27,8 +27,10 @@ buildPythonPackage rec {
     ./patch-shebang.diff
   ];
 
-  PIJUICE_BUILD_BASE = 1;
-  PIJUICE_VERSION = version;
+  env = {
+    PIJUICE_BUILD_BASE = 1;
+    PIJUICE_VERSION = version;
+  };
 
   preBuild = ''
     cd Software/Source
