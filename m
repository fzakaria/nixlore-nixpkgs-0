From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.uring:_use_2.15.1_for_OCaml_5.2_?= =?utf-8?q?=E2=80=93_5.3?=
Date: Tue, 08 Dec 2026 20:08:02 +0000
Message-ID: <599557.patch.b7b736045f82@nixpkgs.nixlore.dev>
In-Reply-To: <599557@nixpkgs.nixlore.dev>
References: <599557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599557/commits/b7b736045f82e09a4862dba6606ffe28dcd9a3ab
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uring/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 0f5ef7f2572c..3e700c24c7c5 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -2,8 +2,10 @@
   lib,
   ocaml,
   version ?
-    if lib.versionAtLeast ocaml.version "5.2" then
+    if lib.versionAtLeast ocaml.version "5.4" then
       "2.15.2"
+    else if lib.versionAtLeast ocaml.version "5.2" then
+      "2.15.1"
     else if lib.versionAtLeast ocaml.version "5.1" then
       "2.14.0"
     else
@@ -29,6 +31,10 @@ let
         minimalOCamlVersion = "5.1.0";
         hash = "sha256-U6B3/ExryC7WLYj1iIUHoXZQluFE56Rf3dwOpux/qIE=";
       };
+      "2.15.1" = {
+        minimalOCamlVersion = "5.2.0";
+        hash = "sha256-j7ivQPKDbOIqjycknQsSI+eQjrAv3U66tWmEIUTdwLE=";
+      };
       "2.15.2" = {
         minimalOCamlVersion = "5.2.0";
         hash = "sha256-zJxaSUKEF8DxNxFZ3m8yjvokdyY7NFl+ls0f4B6ePpA=";
