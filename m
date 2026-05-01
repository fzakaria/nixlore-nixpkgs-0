From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kcoreaddons: cherry-pick security fix
Date: Fri, 01 May 2026 05:24:28 +0000
Message-ID: <515303.patch.6bac6293c0ec@nixpkgs.nixlore.dev>
In-Reply-To: <515303@nixpkgs.nixlore.dev>
References: <515303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515303/commits/6bac6293c0ec381ff7e1aa7ebc9fefb709850fb2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #514682
---
 pkgs/kde/frameworks/kcoreaddons/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/kde/frameworks/kcoreaddons/default.nix b/pkgs/kde/frameworks/kcoreaddons/default.nix
index adeec792b9dd..67d4929fad1e 100644
--- a/pkgs/kde/frameworks/kcoreaddons/default.nix
+++ b/pkgs/kde/frameworks/kcoreaddons/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   qttools,
   shared-mime-info,
   qtdeclarative,
@@ -7,6 +8,14 @@
 mkKdeDerivation {
   pname = "kcoreaddons";
 
+  patches = [
+    # https://kde.org/info/security/advisory-20260427-1.txt
+    (fetchpatch {
+      url = "https://invent.kde.org/frameworks/kcoreaddons/-/commit/6153c9ae025fa570174bb4a143df38fa2f46606b.diff";
+      hash = "sha256-eFHEW7wEuOXClCAoBeo3lpmNcDg1YMwhBcr24pE6Urk=";
+    })
+  ];
+
   hasPythonBindings = true;
 
   extraNativeBuildInputs = [
