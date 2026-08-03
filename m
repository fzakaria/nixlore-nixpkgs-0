From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] meson: set pyproject = true
Date: Mon, 03 Aug 2026 00:20:43 +0000
Message-ID: <548621.patch.e375bc6272d5@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/e375bc6272d599ce9dfa12705f6642d35c93b004
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index b9f326bfb2c8..9b1cb25b2008 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -17,7 +17,7 @@
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
   version = "1.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
@@ -85,6 +85,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     else
       null;
 
+  build-system = [ python3.pkgs.setuptools ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
