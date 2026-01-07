From: "Christian Bruckmayer" <christian.bruckmayer@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: Remove Yosemite compatibility fix that degrades perf significantly
Date: Wed, 07 Jan 2026 18:51:09 +0000
Message-ID: <477832.patch.3b2afea449b6@nixpkgs.nixlore.dev>
In-Reply-To: <477832@nixpkgs.nixlore.dev>
References: <477832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477832/commits/3b2afea449b63f58bf606af2f9b7c9b8d5839280
X-GitHub-Login: ChrisBr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 363397c70dca..0fab25a619be 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -241,8 +241,6 @@ let
             # on darwin, we have /usr/include/tk.h -- so the configure script detects
             # that tk is installed
             "--with-out-ext=tk"
-            # on yosemite, "generating encdb.h" will hang for a very long time without this flag
-            "--with-setjmp-type=setjmp"
           ]
           ++ ops stdenv.hostPlatform.isFreeBSD [
             "rb_cv_gnu_qsort_r=no"
