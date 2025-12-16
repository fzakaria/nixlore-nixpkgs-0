From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocmalPackages.pyml: fix hash mismatch error
Date: Tue, 16 Dec 2025 03:24:28 +0000
Message-ID: <471233.patch.e2e1dda394ac@nixpkgs.nixlore.dev>
In-Reply-To: <471233@nixpkgs.nixlore.dev>
References: <471233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471233/commits/e2e1dda394acbf2e547f28d5124ac325a11aac92
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pyml/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
index 2d63152d9f6b..8f5553ffa59e 100644
--- a/pkgs/development/ocaml-modules/pyml/default.nix
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -12,10 +12,10 @@ buildDunePackage rec {
   version = "20231101";
 
   src = fetchFromGitHub {
-    owner = "thierry-martinez";
+    owner = "ocamllibs";
     repo = "pyml";
-    rev = version;
-    sha256 = "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=";
+    tag = version;
+    hash = "sha256-WPtmj9EEs7P72OXWJg1syIrbLuh7u4V4W4nyozXmSa0=";
   };
 
   buildInputs = [
@@ -38,7 +38,7 @@ buildDunePackage rec {
 
   meta = {
     description = "OCaml bindings for Python";
-    homepage = "https://github.com/thierry-martinez/pyml";
+    homepage = "https://github.com/ocamllibs/pyml";
     license = lib.licenses.bsd2;
   };
 }
