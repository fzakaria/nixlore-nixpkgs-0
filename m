From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] forgejo: 14.0.4 -> 15.0.0
Date: Wed, 27 Aug 2025 08:50:34 +0000
Message-ID: <437452.patch.d5c2bee0d3bc@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/d5c2bee0d3bc6d06c19f924e5e7da5b7c3cfd8ff
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.0
https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/15.0.0.md
(cherry picked from commit bc2fc7ecf1c5d257b96c840bebf8888671a40f8d)
---
 pkgs/by-name/fo/forgejo/generic.nix | 8 --------
 pkgs/by-name/fo/forgejo/package.nix | 8 ++++----
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 1bce89ac55dc..55af534d4fff 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -83,14 +83,6 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "14") [
-    # Backport fix for flaky TestBleveDeleteIssue test from v15.
-    # https://codeberg.org/forgejo/forgejo/pulls/11686
-    (fetchpatch {
-      url = "https://codeberg.org/forgejo/forgejo/commit/a32b0da87c10bb628a9d2203b700f0683e1ae966.patch";
-      hash = "sha256-mY1b35aKsiLNU56Ut/qiLrYj+IR8M2W8dZQiDqkDNxg=";
-    })
   ];
   postPatch = ''
     substituteInPlace modules/setting/server.go --subst-var data
diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 7b60b9dd741f..5c09e8bc4f5e 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "14.0.4";
-  hash = "sha256-kw3oN/Kr+SYF1vVbStaWWV59Pw75mEeF4eUYljI1f+0=";
-  npmDepsHash = "sha256-TjohWmdEZII0ti/T37kQ04Lkoy79VbY02hE1hxrWYx8=";
-  vendorHash = "sha256-Dm+aZMPjrqfHSLzkd9HHTuM8wVLtGpT2Nf5frWtYW10=";
+  version = "15.0.0";
+  hash = "sha256-KAGHascGFj4X6b4BpRqQ8yCedNh0nvHfQgbzJh9fxAc=";
+  npmDepsHash = "sha256-AWvLcAS7EEy796kAQfiQ8sFSh/s+6zNCJEqe4qzQL3s=";
+  vendorHash = "sha256-bP7cykWKwNQrWm9jJT4YYAHRV66HaTwGkvhBqSHgWAA=";
   lts = false;
   nixUpdateExtraArgs = [
     "--override-filename"
