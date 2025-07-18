From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.sphinx-hoverxref: Fix build with sphinx-prompt=1.10.0
Date: Fri, 18 Jul 2025 18:32:53 +0000
Message-ID: <426455.patch.7a9aba51d76a@nixpkgs.nixlore.dev>
In-Reply-To: <426455@nixpkgs.nixlore.dev>
References: <426455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426455/commits/7a9aba51d76a708d75bd2be20ef73f51a899318f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-hoverxref/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-hoverxref/default.nix b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
index 903005d0df9a..af5f7ad7facc 100644
--- a/pkgs/development/python-modules/sphinx-hoverxref/default.nix
+++ b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
@@ -34,6 +34,10 @@ buildPythonPackage rec {
     hash = "sha256-DJ+mHu9IeEYEyf/SD+nDNtWpTf6z7tQzG0ogaECDpkU=";
   };
 
+  postPatch = ''
+    substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
+  '';
+
   nativeBuildInputs = [
     flit-core
 
