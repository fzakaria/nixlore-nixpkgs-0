From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/56] python3Packages.boto: broken only on python3.12+
Date: Tue, 22 Jul 2025 00:23:43 +0000
Message-ID: <427276.patch.49be59b4e815@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/49be59b4e81547a59a1ca9ddc9082e61173baed2
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 3549c6986cf1..a3f005cf206e 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   python,
+  pythonAtLeast,
   nose,
   mock,
   requests,
@@ -61,6 +62,6 @@ buildPythonPackage rec {
     maintainers = [ ];
     # Unmaintained since 2020, archived in the beginning of May 2024 and broken
     # https://github.com/boto/boto/issues/3951
-    broken = true;
+    broken = pythonAtLeast "3.12";
   };
 }
