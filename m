From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: fix 5.1.1 with `withServer = true`
Date: Sun, 26 Apr 2026 00:47:33 +0000
Message-ID: <513537.patch.bfcd286f1d19@nixpkgs.nixlore.dev>
In-Reply-To: <513537@nixpkgs.nixlore.dev>
References: <513537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513537/commits/bfcd286f1d1904b244addccb3770667c98a388e1
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buku/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index 3f91fcb4f5d3..d94f4d6ca512 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -8,9 +8,11 @@
 let
   serverRequire = with python3.pkgs; [
     requests
+    flasgger
     flask
     flask-admin
     flask-api
+    flask-babel
     flask-bootstrap
     flask-paginate
     flask-wtf
@@ -49,6 +51,10 @@ buildPythonApplication (finalAttrs: {
     flake8
     pytest-cov-stub
     pyyaml
+  ]
+  ++ lib.optionals withServer [
+    lxml
+    pytest-timeout
   ];
 
   propagatedBuildInputs = [
