From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] rst2pdf: fix build failure
Date: Wed, 20 Aug 2025 22:10:05 +0000
Message-ID: <435415.patch.a38e4c82ef5a@nixpkgs.nixlore.dev>
In-Reply-To: <435415@nixpkgs.nixlore.dev>
References: <435415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435415/commits/a38e4c82ef5a215964903200f12ec4f85e93a8da
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1a40db764bd1ca377ddb0087027a7da9ac38652)
---
 pkgs/development/python-modules/rst2pdf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rst2pdf/default.nix b/pkgs/development/python-modules/rst2pdf/default.nix
index 4a4f297b4b55..2c8293672bc9 100644
--- a/pkgs/development/python-modules/rst2pdf/default.nix
+++ b/pkgs/development/python-modules/rst2pdf/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage rec {
     hash = "sha256-P/6BbUsyda7iG4/90Isua+TXWQzYixifczy8aZbWN4Y=";
   };
 
+  pythonRelaxDeps = [ "packaging" ];
+
   outputs = [
     "out"
     "man"
