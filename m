From: "Ruby Iris Juric" <ruby@srxl.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtslib-fb: fix build failures
Date: Wed, 27 Aug 2025 13:07:13 +0000
Message-ID: <437511.patch.5618a1e49af4@nixpkgs.nixlore.dev>
In-Reply-To: <437511@nixpkgs.nixlore.dev>
References: <437511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437511/commits/5618a1e49af4930cb8f1d4c75b0cccca40915274
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib-fb/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
index 5704aec8ddb7..18544ca09c3f 100644
--- a/pkgs/development/python-modules/rtslib-fb/default.nix
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -16,12 +16,6 @@ buildPythonPackage rec {
   version = "2.2.3";
   pyproject = true;
 
-  # TypeError: 'method' object does not support the context manager protocol
-  postPatch = ''
-    substituteInPlace rtslib/root.py \
-      --replace-fail "Path(restore_file).open" "Path(restore_file).open('r')"
-  '';
-
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "rtslib-fb";
@@ -38,10 +32,6 @@ buildPythonPackage rec {
     pyudev
   ];
 
-  postInstall = ''
-    install -Dm555 scripts/targetctl -t $out/bin
-  '';
-
   # No tests
   doCheck = false;
 
