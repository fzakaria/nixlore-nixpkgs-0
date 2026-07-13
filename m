From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.gruut: fix langpack version metadata
Date: Mon, 13 Jul 2026 09:37:16 +0000
Message-ID: <541370.patch.445c41eb9872@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/445c41eb98722f55f63070bba9efa43f75a98286
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gruut/language-pack.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gruut/language-pack.nix b/pkgs/development/python-modules/gruut/language-pack.nix
index 37c3d909284c..7103f2ea598e 100644
--- a/pkgs/development/python-modules/gruut/language-pack.nix
+++ b/pkgs/development/python-modules/gruut/language-pack.nix
@@ -17,6 +17,10 @@ buildPythonPackage rec {
     cd "${pname}"
   '';
 
+  postPatch = ''
+    echo "${version}" > "gruut_lang_${lang}/VERSION"
+  '';
+
   pythonImportsCheck = [ "gruut_lang_${lang}" ];
 
   doCheck = false;
