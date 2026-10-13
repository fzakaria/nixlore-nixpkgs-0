From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: set soname to libsqlite3.so.0
Date: Tue, 13 Oct 2026 11:23:13 +0000
Message-ID: <573565.patch.9af61398db9b@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565/commits/9af61398db9bcfdefed1e3a4de6baca84002f406
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since sqlite 3.48.0, the default build of sqlite with autosetup does not set the
soname of the runtime library, so linkers record `libsqlite3.so`, without a
version. In Nix, this works fine, but outside Nix, `libsqlite3.so` tends to be
shipped only by development packages of sqlite. For instance, on Debian,
`libsqlite3-0` only ships the `.so.0` variant, and it is `libsqlite3-dev`, which
production machines would usually not have, that ships the `.so` symbolic link.

The code of sqlite contains various references to this mechanism, as it seems to
have sparked quite a lot of discussions in the past, eg.:

- https://sqlite.org/src/forumpost/5a3b44f510df8ded
- https://github.com/sqlite/sqlite/blob/4226522153ecdf8a18c9498e0f12cee469398965/autosetup/sqlite-config.tcl#L356-L363
- https://github.com/sqlite/sqlite/blob/4226522153ecdf8a18c9498e0f12cee469398965/autosetup/sqlite-config.tcl#L901-L904

The last link, in particular, quotes:

> Enabling soname breaks linking for the --dynlink-tools feature, and this
> project has no direct use for soname, so default to none. Package maintainers,
> on the other hand, like to have an soname.

As the package maintainers this quote refers to, I believe we would like to have
a proper soname indeed, and this commit is what adds it back. We add it only to
ELF targets to avoid situations where configure aborts because the linker cannot
set it, eg. on Darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/sqlite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 65ee34162a9d..8a9e1b52116d 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -162,7 +162,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!interactive) "--disable-readline"
   # autosetup only looks up readline.h in predefined set of directories.
   ++ lib.optional interactive "--with-readline-header=${lib.getDev readline}/include/readline/readline.h"
-  ++ lib.optional (stdenv.hostPlatform.isStatic) "--disable-shared";
+  ++ lib.optional (stdenv.hostPlatform.isStatic) "--disable-shared"
+  # keep the libsqlite3.so.0 soname that 3.48.0 stopped setting by default
+  ++ lib.optional stdenv.hostPlatform.isElf "--soname=legacy";
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-DSQLITE_ENABLE_COLUMN_METADATA"
