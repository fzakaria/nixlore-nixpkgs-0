From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowbar: unstable-2020-04-23->4.2
Date: Wed, 29 Jul 2026 00:34:10 +0000
Message-ID: <546888.patch.60d258db3cc5@nixpkgs.nixlore.dev>
In-Reply-To: <546888@nixpkgs.nixlore.dev>
References: <546888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546888/commits/60d258db3cc5c8a6e49d1f4c2d791a0f224dfb27
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crowbar/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crowbar/package.nix b/pkgs/by-name/cr/crowbar/package.nix
index 893db6ece31c..1898c4e018bf 100644
--- a/pkgs/by-name/cr/crowbar/package.nix
+++ b/pkgs/by-name/cr/crowbar/package.nix
@@ -8,16 +8,16 @@
   tigervnc,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "crowbar";
-  version = "unstable-2020-04-23";
+  version = "4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "galkan";
     repo = "crowbar";
-    rev = "500d633ff5ddfcbc70eb6d0b4d2181e5b8d3c535";
-    sha256 = "05m9vywr9976pc7il0ak8nl26mklzxlcqx0p8rlfyx1q766myqzf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tLtQwrCh304I0AYCgSiFfMhJd0CdbAXSMymjd6SSC8A=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -44,4 +44,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pamplemousse ];
   };
-}
+})
