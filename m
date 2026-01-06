From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.pagelabels: make pdfrw a (propagated) dependency
Date: Tue, 06 Jan 2026 21:19:13 +0000
Message-ID: <477554.patch.fe21c72e395d@nixpkgs.nixlore.dev>
In-Reply-To: <477554@nixpkgs.nixlore.dev>
References: <477554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477554/commits/fe21c72e395df94cda7a4ee9d29a7cfd5470abf7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pagelabels/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pagelabels/default.nix b/pkgs/development/python-modules/pagelabels/default.nix
index 9ec16df309e0..f10f11c46413 100644
--- a/pkgs/development/python-modules/pagelabels/default.nix
+++ b/pkgs/development/python-modules/pagelabels/default.nix
@@ -15,7 +15,9 @@ buildPythonPackage rec {
     sha256 = "sha256-GAEyhECToKnIWBxnYTSOsYKZBjl50b/82mZ68i8I2ug=";
   };
 
-  buildInputs = [ pdfrw ];
+  dependencies = [
+    pdfrw
+  ];
 
   # upstream doesn't contain tests
   doCheck = false;
