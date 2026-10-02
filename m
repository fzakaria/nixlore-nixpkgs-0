From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invoiceplane: 1.7.2 -> 1.7.2.1
Date: Fri, 02 Oct 2026 20:25:48 +0000
Message-ID: <569570.patch.f231018897c7@nixpkgs.nixlore.dev>
In-Reply-To: <569570@nixpkgs.nixlore.dev>
References: <569570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569570/commits/f231018897c7840f515cefb0c2e62909a6da55f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2762a77f1b722282cb5e33e8de26e26a1571242)
---
 pkgs/by-name/in/invoiceplane/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index b50aa14138a6..7b815c457931 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -21,19 +21,20 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "invoiceplane";
-  inherit version;
+  # unstable-2026-09-28 version syntax not supported here
+  version = "1.7.2.1";
 
   src = fetchFromGitHub {
     owner = "InvoicePlane";
     repo = "InvoicePlane";
-    tag = "v${version}";
-    hash = "sha256-LC/c1wdVNguv8BrrY7ysVwomgG8uTPoY1Fw8/EPFk2I=";
+    rev = "a934e27e6c0961ac96d4b8c19baf6e17c03beb1f";
+    hash = "sha256-Nh0F0IGiY25g2MvuEdLs/p2oIAJuni116KKwzyVSa9c=";
   };
 
   # Composer.lock validation currently fails for unknown reason
   composerStrictValidation = true;
 
-  vendorHash = "sha256-BRNglvJMREFD9iHPqXycw1WYlxuV9fL8/Zoba2Z3p8w=";
+  vendorHash = "sha256-bkPoUd+u1wKM+CpbrbmD8lT6zyMKf/vx6km5kzo9s5Q=";
 
   nativeBuildInputs = [
     yarnConfigHook
