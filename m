From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.subunit: set pname and version instead of name
Date: Mon, 02 Feb 2026 20:58:51 +0000
Message-ID: <486380.patch.3a39cb2d0bfd@nixpkgs.nixlore.dev>
In-Reply-To: <486380@nixpkgs.nixlore.dev>
References: <486380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486380/commits/3a39cb2d0bfdbbfa524b4db89b9ba6149f556391
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subunit/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index 15015e9e7ce7..5c72895951c4 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -17,7 +17,12 @@
 }:
 
 buildPythonPackage {
-  inherit (subunit) name src meta;
+  inherit (subunit)
+    pname
+    version
+    src
+    meta
+    ;
   pyproject = true;
 
   postPatch = ''
