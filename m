From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchao: prevent +git from being appended to version metadata during build
Date: Mon, 20 Jul 2026 17:24:15 +0000
Message-ID: <543915.patch.b3ebde502dc1@nixpkgs.nixlore.dev>
In-Reply-To: <543915@nixpkgs.nixlore.dev>
References: <543915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543915/commits/b3ebde502dc10261629f4e8c1823eda48aa41a96
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchao/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index d401264b71c2..984b3fadbee6 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -83,6 +83,8 @@ buildPythonPackage (finalAttrs: {
 
   env = {
     USE_SYSTEM_LIBS = true;
+    # if this is unset, build script will append '+git' to the version number
+    VERSION_SUFFIX = "";
   };
 
   # Otherwise, the tests are loading the python module from the source instead of the installed one
