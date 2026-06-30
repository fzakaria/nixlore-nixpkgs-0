From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/systems: add picolibc
Date: Tue, 30 Jun 2026 12:16:36 +0000
Message-ID: <537028.patch.5241238f68a7@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028/commits/5241238f68a7f26a93ef37ee021406c29e332219
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 ++
 lib/systems/inspect.nix | 3 +++
 lib/systems/parse.nix   | 2 ++
 3 files changed, 7 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 273c07a0a8f9..eff129fb1e5d 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -170,6 +170,8 @@ let
             "relibc"
           else if final.isMusl then
             "musl"
+          else if final.isPicolibc then
+            "picolibc"
           else if final.isUClibc then
             "uclibc"
           else if final.isAndroid then
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 627d7e1ad38c..9455828b2f9f 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -435,6 +435,9 @@ rec {
         muslabin32
         muslabi64
       ];
+    isPicolibc = {
+      abi = abis.picolibc;
+    };
     isUClibc =
       with abis;
       map (a: { abi = a; }) [
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 1cd608d7c760..39539142cb8c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -743,6 +743,8 @@ rec {
     };
     musl = { };
 
+    picolibc = { };
+
     uclibceabi = {
       float = "soft";
       eabi = true;
