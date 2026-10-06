From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pip: access sphinx ? meta.problems.unsupportedPython instead of sphinx.disabled
Date: Tue, 06 Oct 2026 08:16:33 +0000
Message-ID: <570803.patch.c1a315dba26b@nixpkgs.nixlore.dev>
In-Reply-To: <570803@nixpkgs.nixlore.dev>
References: <570803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570803/commits/c1a315dba26b1e0057e169fc73b201ffe70fb5cf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index b12013744b3d..6578473fb5be 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -30,7 +30,7 @@
 
 let
 
-  sphinxSupported = !sphinx.disabled;
+  sphinxSupported = !sphinx ? meta.problems.unsupportedPython;
 
   self = buildPythonPackage rec {
     pname = "pip";
