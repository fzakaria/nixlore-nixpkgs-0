From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: backport patch for flaky TestBleveDeleteIssue test from v15
Date: Tue, 14 Apr 2026 13:51:17 +0000
Message-ID: <509969.c4244406831@nixpkgs.nixlore.dev>
In-Reply-To: <509969@nixpkgs.nixlore.dev>
References: <509969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509969#issuecomment-4244406831
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about

```diff
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 7941ab8de3b5..9873ea72fac6 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -25,6 +25,7 @@
   runCommand,
   stdenv,
   fetchFromCodeberg,
+  fetchpatch,
   buildNpmPackage,
   writableTmpDirAsHomeHook,
 }:
@@ -82,6 +83,14 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "14") [
+    # Backport fix for flaky TestBleveDeleteIssue test from v15.
+    # https://codeberg.org/forgejo/forgejo/pulls/11686
+    (fetchpatch {
+      url = "https://codeberg.org/forgejo/forgejo/commit/a32b0da87c10bb628a9d2203b700f0683e1ae966.patch";
+      hash = "sha256-mY1b35aKsiLNU56Ut/qiLrYj+IR8M2W8dZQiDqkDNxg=";
+    })
   ];
 
   postPatch = ''

```
