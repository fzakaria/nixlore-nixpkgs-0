From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] isso: remove misaka dependency
Date: Mon, 21 Sep 2026 16:53:20 +0000
Message-ID: <565604.patch.a5edf285588d@nixpkgs.nixlore.dev>
In-Reply-To: <565604@nixpkgs.nixlore.dev>
References: <565604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565604/commits/a5edf285588d6fe34ca1e6ec3f43145f5f42bd6c
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isso/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
index e5f971b48f61..51f0ae57deb2 100644
--- a/pkgs/by-name/is/isso/package.nix
+++ b/pkgs/by-name/is/isso/package.nix
@@ -34,12 +34,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Remove when https://github.com/isso-comments/isso/pull/973 is available.
     substituteInPlace isso/tests/test_comments.py \
       --replace "self.client.delete_cookie('localhost.local', '1')" "self.client.delete_cookie(key='1', domain='localhost')"
+    # Remove test for (misaka) outdated alternative to mistune
+    # so we can drop misaka from nixpkgs.
+    rm isso/tests/test_html_misaka.py
   '';
 
   propagatedBuildInputs = with python3Packages; [
     itsdangerous
     jinja2
-    misaka
     mistune
     html5lib
     werkzeug
