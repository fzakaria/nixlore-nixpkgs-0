From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] stdenv/check-meta: move negation outside loop, avoid primop if undefined
Date: Tue, 28 Apr 2026 18:11:00 +0000
Message-ID: <514492.patch.df268eb420bc@nixpkgs.nixlore.dev>
In-Reply-To: <514492@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492/commits/df268eb420bcc356de685d8b7901b9ca42e052ad
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 67144ac147e6..e9923aa995c9 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -387,10 +387,13 @@ let
 
   checkOutputsToInstall =
     attrs:
-    let
-      actualOutputs = attrs.outputs or [ "out" ];
-    in
-    any (output: !elem output actualOutputs) (attrs.meta.outputsToInstall or [ ]);
+    attrs.meta ? outputsToInstall
+    && (
+      let
+        actualOutputs = attrs.outputs or [ "out" ];
+      in
+      !all (output: elem output actualOutputs) attrs.meta.outputsToInstall
+    );
 
   # Check if a derivation is valid, that is whether it passes checks for
   # e.g brokenness or license.
