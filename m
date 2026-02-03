From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/doc-support/options-doc: use resolveDefaultNix in declStr
Date: Tue, 03 Feb 2026 19:54:29 +0000
Message-ID: <486662.patch.eafad725a74d@nixpkgs.nixlore.dev>
In-Reply-To: <486662@nixpkgs.nixlore.dev>
References: <486662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486662/commits/eafad725a74d2e4992b7f5c587f1b3bb0f17436c
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Append "default.nix" to `declStr` when it points to a directory. Some options are declared inside "default.nix" files but imported by referencing the directory rather than the full file path, which previously caused those declarations to be not transformed correctly.
---
 doc/doc-support/options-doc.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/doc-support/options-doc.nix b/doc/doc-support/options-doc.nix
index aa24f16901c5..538380309827 100644
--- a/doc/doc-support/options-doc.nix
+++ b/doc/doc-support/options-doc.nix
@@ -12,10 +12,10 @@ let
   transformDeclaration =
     decl:
     let
-      declStr = toString decl;
-      subpath = lib.removePrefix "/" (lib.removePrefix root declStr);
+      resolvedDeclStr = toString (lib.filesystem.resolveDefaultNix decl);
+      subpath = lib.removePrefix "/" (lib.removePrefix root resolvedDeclStr);
     in
-    assert lib.hasPrefix root declStr;
+    assert lib.hasPrefix root resolvedDeclStr;
     {
       url = "https://github.com/NixOS/nixpkgs/blob/master/${subpath}";
       name = subpath;
