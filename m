From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-bcrypt: backport upstream test fix for long passwords
Date: Sun, 30 Nov 2025 19:24:32 +0000
Message-ID: <466635.patch.77eba3ff7b24@nixpkgs.nixlore.dev>
In-Reply-To: <466635@nixpkgs.nixlore.dev>
References: <466635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466635/commits/77eba3ff7b244ac58edf12325dd881dabb5fe273
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-bcrypt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/flask-bcrypt/default.nix b/pkgs/development/python-modules/flask-bcrypt/default.nix
index a1f4cacc0cf6..83771359fcb6 100644
--- a/pkgs/development/python-modules/flask-bcrypt/default.nix
+++ b/pkgs/development/python-modules/flask-bcrypt/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-WlIholi/nzq6Ikc0LS6FhG0Q5Kz0kvvAlA2YJ7EksZ4=";
   };
 
+  postPatch = ''
+    # Backport fix for test_long_password from upstream PR: https://github.com/maxcountryman/flask-bcrypt/pull/96
+    substituteInPlace test_bcrypt.py \
+      --replace-fail "self.assertTrue(self.bcrypt.check_password_hash(pw_hash, 'A' * 80))" \
+                     "self.assertTrue(self.bcrypt.check_password_hash(pw_hash, 'A' * 72))"
+  '';
+
   propagatedBuildInputs = [
     flask
     bcrypt
