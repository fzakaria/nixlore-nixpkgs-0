From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pricehist: relax lxml dependency
Date: Mon, 17 Nov 2025 05:12:02 +0000
Message-ID: <462472.patch.feb97a50f11b@nixpkgs.nixlore.dev>
In-Reply-To: <462472@nixpkgs.nixlore.dev>
References: <462472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462472/commits/feb97a50f11b3c76dee9be24e965f6ea5f519052
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 00ed59849993..759987f78817 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -27,6 +27,10 @@ python3Packages.buildPythonApplication rec {
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "lxml"
+  ];
+
   nativeCheckInputs = with python3Packages; [
     responses
     pytest-mock
