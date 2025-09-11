From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] aalib: fix build with clang 19
Date: Thu, 11 Sep 2025 16:38:20 +0000
Message-ID: <442086.patch.14c9ad03bffb@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/14c9ad03bffb7d971e42ddff4957ba54ed07b191
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Modify `aalib.c` to include `stdlib.h`

fixes #334962
---
 pkgs/by-name/aa/aalib/clang.patch | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/aa/aalib/clang.patch b/pkgs/by-name/aa/aalib/clang.patch
index 5f8fa80f387d..2ed572a906f4 100644
--- a/pkgs/by-name/aa/aalib/clang.patch
+++ b/pkgs/by-name/aa/aalib/clang.patch
@@ -72,3 +72,11 @@ diff -ur a/src/aatest.c b/src/aatest.c
  #include "aalib.h"
  int main(int argc, char **argv)
  {
+diff -ur a/src/aalib.c b/src/aalib.c
+--- a/src/aalib.c   2001-04-26 10:37:31.000000000 -0400
++++ b/src/aalib.c   2025-06-02 00:52:04.119364652 -0400
+@@ -1,3 +1,4 @@
++#include <stdlib.h>
+ #include <stdio.h>
+ #include <string.h>
+ #include <malloc.h>
