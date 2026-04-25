From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixd: build against nixComponents_2_31
Date: Sat, 25 Apr 2026 11:05:45 +0000
Message-ID: <513339.patch.e61fd8421e70@nixpkgs.nixlore.dev>
In-Reply-To: <513339@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339/commits/e61fd8421e7072d09a10df3158bc22e67ac18f90
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.31 stopped including globals.hh from store-api.hh, hiding the
nix::initLibStore declaration that nixt/InitEval.h relies on. Add the
include explicitly via a downstream patch.
---
 .../tools/language-servers/nixd/default.nix     |  8 +++++++-
 .../nixd/nixt-nix-2.31-globals.patch            | 17 +++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/language-servers/nixd/nixt-nix-2.31-globals.patch

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index bdb4bcaff32c..7d91e328e847 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  nixComponents = nixVersions.nixComponents_2_30;
+  nixComponents = nixVersions.nixComponents_2_31;
   common = rec {
     version = "2.9.0";
 
@@ -109,6 +109,12 @@ in
         "dev"
       ];
 
+      patches = [
+        # Nix 2.31 stopped including globals.hh from store-api.hh, hiding
+        # the nix::initLibStore declaration.
+        ./nixt-nix-2.31-globals.patch
+      ];
+
       buildInputs = [
         nixComponents.nix-main
         nixComponents.nix-expr
diff --git a/pkgs/development/tools/language-servers/nixd/nixt-nix-2.31-globals.patch b/pkgs/development/tools/language-servers/nixd/nixt-nix-2.31-globals.patch
new file mode 100644
index 000000000000..1c4689d520f0
--- /dev/null
+++ b/pkgs/development/tools/language-servers/nixd/nixt-nix-2.31-globals.patch
@@ -0,0 +1,17 @@
+nixt: include <nix/store/globals.hh> for initLibStore
+
+Nix 2.31 stopped including globals.hh from store-api.hh, so the
+nix::initLibStore declaration is no longer visible transitively.
+
+diff --git a/include/nixt/InitEval.h b/include/nixt/InitEval.h
+index 1111111..2222222 100644
+--- a/include/nixt/InitEval.h
++++ b/include/nixt/InitEval.h
+@@ -8,6 +8,7 @@
+ #include <nix/flake/settings.hh>
+ #include <nix/main/plugin.hh>
+ #include <nix/main/shared.hh>
++#include <nix/store/globals.hh>
+ #include <nix/store/store-api.hh>
+ 
+ namespace nixt {
