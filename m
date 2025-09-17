From: "IRONM00N" <me@ironmoon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.autosubst-ocaml: 1.1+8.20 -> 1.1+9.0
Date: Wed, 17 Sep 2025 00:15:42 +0000
Message-ID: <443607.patch.a246280b51a9@nixpkgs.nixlore.dev>
In-Reply-To: <443607@nixpkgs.nixlore.dev>
References: <443607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443607/commits/a246280b51a96cad3a8449969d25dade07cf5de4
X-GitHub-Login: ironm00n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/autosubst-ocaml/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/coq-modules/autosubst-ocaml/default.nix b/pkgs/development/coq-modules/autosubst-ocaml/default.nix
index 155309dbbccd..6e78fcb67f19 100644
--- a/pkgs/development/coq-modules/autosubst-ocaml/default.nix
+++ b/pkgs/development/coq-modules/autosubst-ocaml/default.nix
@@ -9,6 +9,7 @@ mkCoqDerivation {
   pname = "autosubst-ocaml";
   owner = "uds-psl";
 
+  release."1.1+9.0".sha256 = "sha256-fCQjmF+0ik2QdKog61VfIv5ERmw+AJO8y5+CWmDGGk0=";
   release."1.1+8.20".sha256 = "sha256-S3uKkwbGFsvauP9lKc3UsdszHahbZQhlOOK3fCBXlSE=";
   release."1.1+8.19".sha256 = "sha256-AGbhw/6lg4GpDE6hZBhau9DLW7HVXa0UzGvJfSV8oHE=";
 
@@ -16,6 +17,10 @@ mkCoqDerivation {
   defaultVersion =
     with lib.versions;
     lib.switch coq.coq-version [
+      {
+        case = isEq "9.0";
+        out = "1.1+9.0";
+      }
       {
         case = isEq "8.20";
         out = "1.1+8.20";
