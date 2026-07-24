From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: replace deprecated pcre with pcre2
Date: Fri, 24 Jul 2026 11:30:55 +0000
Message-ID: <545208.patch.3618012eeb96@nixpkgs.nixlore.dev>
In-Reply-To: <545208@nixpkgs.nixlore.dev>
References: <545208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545208/commits/3618012eeb9619eb9bc5660a66c1a574c1935e33
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/rs/rspamd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 8c41fe9c2934..dc61e8cb51b5 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -20,8 +20,8 @@
   libsodium,
   lua,
   luajit,
+  pcre2,
   openssl,
-  pcre,
   ragel,
   sqlite,
   vectorscan,
@@ -70,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     libsodium
     (if withLuaJIT then luajit else lua)
+    pcre2
     openssl
-    pcre
     ragel
     sqlite
     vectorscan
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool' "ENABLE_JEMALLOC" true)
     (cmakeBool' "ENABLE_LUAJIT" withLuaJIT)
     # pcre2 jit seems to cause crashes: https://github.com/NixOS/nixpkgs/pull/181908
-    (cmakeBool' "ENABLE_PCRE2" false)
+    (cmakeBool' "ENABLE_PCRE2" true)
     # doctest 2.5.0 compat problems https://github.com/rspamd/rspamd/issues/5994
     (cmakeBool' "SYSTEM_DOCTEST" false)
     (cmakeBool' "SYSTEM_XXHASH" true)
