From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.ntc-templates: relax textfsm constraint
Date: Tue, 22 Jul 2025 07:56:18 +0000
Message-ID: <427379.patch.8dea26e4797e@nixpkgs.nixlore.dev>
In-Reply-To: <427379@nixpkgs.nixlore.dev>
References: <427379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427379/commits/8dea26e4797e6643645fe0a2d88604ec6da210ce
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b089ae6ba6f9b63c3f2b22f5fd88a852eb7f1ec)
---
 pkgs/development/python-modules/ntc-templates/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ntc-templates/default.nix b/pkgs/development/python-modules/ntc-templates/default.nix
index 5619fc76cbc9..cae6faa9f594 100644
--- a/pkgs/development/python-modules/ntc-templates/default.nix
+++ b/pkgs/development/python-modules/ntc-templates/default.nix
@@ -28,7 +28,9 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ textfsm ];
+  pythonRelaxDeps = [ "textfsm" ];
+
+  dependencies = [ textfsm ];
 
   nativeCheckInputs = [
     invoke
