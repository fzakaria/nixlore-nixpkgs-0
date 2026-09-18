From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tclModules.expect_5: fix unpatched bash scripts
Date: Fri, 18 Sep 2026 12:39:45 +0000
Message-ID: <564577.patch.8291cd3378f5@nixpkgs.nixlore.dev>
In-Reply-To: <564577@nixpkgs.nixlore.dev>
References: <564577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564577/commits/8291cd3378f5a510dd82a5dd9cbfca5a3892a607
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
index 2cda3a33300c..6c0a44a5fae9 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect_5/package.nix
@@ -6,6 +6,7 @@
   tcl,
   makeWrapper,
   autoreconfHook,
+  bashNonInteractive,
   fetchpatch,
   replaceVars,
 }:
@@ -49,6 +50,10 @@ tcl.mkTclDerivation rec {
     makeWrapper
   ];
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   strictDeps = true;
 
   env = {
