From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] glibc: switch to gettext-tools
Date: Sun, 27 Sep 2026 13:11:19 +0000
Message-ID: <567488.patch.06d474e63c6a@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/06d474e63c6a963b7a06fc8461230cbc1061f0ff
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in b7e62e3e73256c62db9d0d2f3250bea01b69fd71, we need `msgfmt` to produce the `.mo` files.
---
 pkgs/development/libraries/glibc/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 4db1dac187ed..c8db93132e5a 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -33,7 +33,7 @@
   libpng ? null,
   libidn2,
   bison,
-  gettext,
+  gettext-tools,
   python3Minimal,
 }:
 
@@ -243,7 +243,7 @@ stdenv.mkDerivation (
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [
       bison
-      gettext
+      gettext-tools
       python3Minimal
     ]
     ++ extraNativeBuildInputs;
