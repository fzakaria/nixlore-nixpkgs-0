From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_top: 4.1.1 -> 4.1.3
Date: Sun, 21 Sep 2025 19:13:58 +0000
Message-ID: <444501.c3316204057@nixpkgs.nixlore.dev>
In-Reply-To: <444501@nixpkgs.nixlore.dev>
References: <444501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444501#issuecomment-3316204057
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No longer depends on libbsd

@NickCao It still does: see https://gitlab.com/pg_top/pg_top/-/blob/main/CMakeLists.txt#L255 and the below output:

```
> git branch --show-current
pg_top
> git diff
diff --git a/pkgs/by-name/pg/pg_top/package.nix b/pkgs/by-name/pg/pg_top/package.nix
index f9125c384d70..a7c76610deee 100644
--- a/pkgs/by-name/pg/pg_top/package.nix
+++ b/pkgs/by-name/pg/pg_top/package.nix
@@ -3,7 +3,6 @@
   docutils,
   fetchurl,
   lib,
-  libbsd,
   ncurses,
   libpq,
   stdenv,
@@ -19,7 +18,6 @@ stdenv.mkDerivation rec {
   };

   buildInputs = [
-    libbsd
     libpq
     ncurses
   ];
> nix-build -A pg_top
...
-- Performing Test TIME_T_DEFINED - Success
CMake Error at CMakeLists.txt:255 (find_library):
  Could not find LIBBSD using the following names: bsd


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/bi5fbcyxyzbcsmkkw1s2ia7xv19pjkx8-pg_top-4.1.3.drv' failed with exit code 1;
```
