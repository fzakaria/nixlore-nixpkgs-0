From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] libgit2: 1.9.1 -> 1.9.2
Date: Fri, 12 Dec 2025 22:24:06 +0000
Message-ID: <470269.patch.980cde70d12d@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/980cde70d12defb87f8069ef31888dc221a11b95
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libgit2/libgit2/compare/v1.9.1...v1.9.2
Release notes: https://github.com/libgit2/libgit2/releases/tag/v1.9.2

This includes fixes for two security issues. Nixpkgs vendored a patch
for one of these in https://github.com/NixOS/nixpkgs/pull/452376, which
is removed here now that it is in a release.

(cherry picked from commit 6e972acb34df113e392ec2c589c6a4a33a5ed023)
---
 .../fix-ssh-custom-heap-buffer-overflow.patch | 31 -------------------
 pkgs/by-name/li/libgit2/package.nix           |  9 ++----
 2 files changed, 2 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgit2/fix-ssh-custom-heap-buffer-overflow.patch

diff --git a/pkgs/by-name/li/libgit2/fix-ssh-custom-heap-buffer-overflow.patch b/pkgs/by-name/li/libgit2/fix-ssh-custom-heap-buffer-overflow.patch
deleted file mode 100644
index 8c8550a1ce2b..000000000000
--- a/pkgs/by-name/li/libgit2/fix-ssh-custom-heap-buffer-overflow.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-commit 4277cc75bc147d0af6ffddc7db96f48492977968
-Author: bakersdozen123 <taunts_bakers_3r@icloud.com>
-Date:   Sat Oct 11 09:56:48 2025 -0700
-
-    ssh: fix custom ssh heap buffer overflow
-    
-    The `ssh_custom_free()` function calls `strlen()` on the `publickey`
-    field, which stores binary data, not a null-terminated string. This
-    causes a heap buffer overflow when the public key data is not
-    null-terminated or contains embedded null bytes.
-    
-    The `publickey` field stores binary data, as required by the underlying
-    `libssh2_userauth_publickey()` function, which accepts a public key
-    parameter of the type `const unsigned char*`.
-    
-    Use the stored `publickey_len` instead of `strlen()` to determine the
-    correct buffer size.
-
-diff --git a/src/libgit2/transports/credential.c b/src/libgit2/transports/credential.c
-index b47bd63a1..7d0eacecf 100644
---- a/src/libgit2/transports/credential.c
-+++ b/src/libgit2/transports/credential.c
-@@ -161,7 +161,7 @@ static void ssh_custom_free(struct git_credential *cred)
- 
- 	if (c->publickey) {
- 		/* Zero the memory which previously held the publickey */
--		size_t key_len = strlen(c->publickey);
-+		size_t key_len = c->publickey_len;
- 		git__memzero(c->publickey, key_len);
- 		git__free(c->publickey);
- 	}
diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index a244a72cfa3d..7a6d5c1ad278 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.1";
+  version = "1.9.2";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   outputs = [
@@ -36,14 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/xI3v7LNhpgfjv/m+sZwYDhhYvS6kQYxiiiG3+EF8Mw=";
+    hash = "sha256-TCeEh8DpVoxpF/HkahxM3ONDjawAkIiMo6S7ogG3fLg=";
   };
 
-  patches = [
-    # https://github.com/libgit2/libgit2/pull/7146
-    ./fix-ssh-custom-heap-buffer-overflow.patch
-  ];
-
   cmakeFlags = [
     "-DREGEX_BACKEND=pcre2"
     "-DUSE_HTTP_PARSER=llhttp"
