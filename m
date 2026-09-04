From: "hakan-demirli" <ehdemirli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: skip documentation tests
Date: Fri, 04 Sep 2026 22:08:08 +0000
Message-ID: <560020.patch.00588fd9037c@nixpkgs.nixlore.dev>
In-Reply-To: <560020@nixpkgs.nixlore.dev>
References: <560020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560020/commits/00588fd9037c0f7550f9346ce697010c3cd98b77
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inline-snapshot/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index fd694d13f53d..4997f6756729 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -65,6 +65,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tests don't play nice with pytest-xdist
     "tests/test_typing.py"
+    # Sensitive to formatter versions
+    "tests/test_docs.py"
   ];
 
   meta = {
