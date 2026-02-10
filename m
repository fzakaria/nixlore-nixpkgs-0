From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Offpunk: 2.8 -> 3.0
Date: Tue, 10 Feb 2026 10:08:37 +0000
Message-ID: <489026.patch.ffbc18888d4d@nixpkgs.nixlore.dev>
In-Reply-To: <489026@nixpkgs.nixlore.dev>
References: <489026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489026/commits/ffbc18888d4df2b7706fe64b44ca7dbbd402c35b
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 462acbcc275e..c054975d9bbc 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromSourcehut,
   file,
+  gettext,
   installShellFiles,
   less,
   offpunk,
@@ -14,7 +15,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "offpunk";
-  version = "2.8";
+  version = "3.0";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.7";
@@ -23,12 +24,12 @@ python3Packages.buildPythonApplication rec {
     owner = "~lioploum";
     repo = "offpunk";
     rev = "v${version}";
-    hash = "sha256-s/pEN7n/g9o8a/hYTC39PgbBLyCUwN5LIggqUSMKRS4=";
+    hash = "sha256-5SoMa93QbwbsryeHGc3pkkDA8v9eonZvuflSuDV2hmI=";
   };
 
   build-system = with python3Packages; [ hatchling ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ gettext installShellFiles ];
 
   dependencies = [
     file
