From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] build-support/make-pkgconfigitem: remove throwIfNot usage
Date: Tue, 26 May 2026 18:28:54 +0000
Message-ID: <524535.patch.d9fbb836ad34@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/d9fbb836ad340dcf094b193ee39d57748d7335a2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/make-pkgconfigitem/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
index d78d1c022f9e..0502c70ee860 100644
--- a/pkgs/build-support/make-pkgconfigitem/default.nix
+++ b/pkgs/build-support/make-pkgconfigitem/default.nix
@@ -34,7 +34,8 @@ let
 
   keywordsSection =
     let
-      mustBeAList = attr: attrName: lib.throwIfNot (lib.isList attr) "'${attrName}' must be a list" attr;
+      mustBeAList =
+        attr: attrName: if !(lib.isList attr) then throw "'${attrName}' must be a list" else attr;
     in
     {
       "Name" = name;
