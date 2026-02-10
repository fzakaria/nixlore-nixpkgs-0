From: "Vincent Laporte" <vincent.laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.multipart_form: 0.7.0 -> 0.8.0
Date: Tue, 10 Feb 2026 19:31:41 +0000
Message-ID: <489177.patch.8eb016bdc3e9@nixpkgs.nixlore.dev>
In-Reply-To: <489177@nixpkgs.nixlore.dev>
References: <489177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489177/commits/8eb016bdc3e947c78da6d3cf386606d6de41aaba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/multipart_form/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/multipart_form/default.nix b/pkgs/development/ocaml-modules/multipart_form/default.nix
index 98166d7d1577..b4049bdfe851 100644
--- a/pkgs/development/ocaml-modules/multipart_form/default.nix
+++ b/pkgs/development/ocaml-modules/multipart_form/default.nix
@@ -14,13 +14,13 @@
   uutf,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "multipart_form";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchurl {
-    url = "https://github.com/dinosaure/multipart_form/releases/download/v${version}/multipart_form-${version}.tbz";
-    hash = "sha256-IqGGnDJtE0OKrtt+ah1Cy9zx4wavEl9eXXjZSh/M2JE=";
+    url = "https://github.com/dinosaure/multipart_form/releases/download/v${finalAttrs.version}/multipart_form-${finalAttrs.version}.tbz";
+    hash = "sha256-lQdAZ5vmBOhkH1V3MuqYi+UGpyJPsSkoU6kEGYvchWA=";
   };
 
   propagatedBuildInputs = [
@@ -42,4 +42,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
