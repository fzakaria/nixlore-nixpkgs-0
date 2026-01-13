From: "jys1670" <jys1670@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Tue, 13 Jan 2026 18:08:47 +0000
Message-ID: <479767.patch.cfd5a5e7e8a2@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767/commits/cfd5a5e7e8a28c835f46d6e227176f9d0489845c
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/17.nix      | 2 +-
 pkgs/development/compilers/jetbrains-jdk/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index 1991c7f5bf31..f95d35e8eb43 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -60,7 +60,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
     hash = "sha256-Ckv2SNugHK75Af+ZzI91+QodOHIa5TMcjVQYsO45mQo=";
   };
 
-  env = {
+  env = (oldAttrs.env or { }) // {
     BOOT_JDK = openjdk17-bootstrap.home;
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
     SOURCE_DATE_EPOCH = 1745907200;
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 7d8592aff977..921929b5a54c 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -62,7 +62,7 @@ jdk.overrideAttrs (oldAttrs: rec {
     hash = "sha256-P2boCbGB66X8LB4sZHGFO8lqHbv6F4kqGVMGBd9yKu0=";
   };
 
-  env = {
+  env = (oldAttrs.env or { }) // {
     BOOT_JDK = jdk.home;
     # run `git log -1 --pretty=%ct` in jdk repo for new value on update
     SOURCE_DATE_EPOCH = 1765114563;
