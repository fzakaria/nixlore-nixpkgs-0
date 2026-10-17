From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellij: add missing `sqlite` depend
Date: Sat, 17 Oct 2026 20:44:54 +0000
Message-ID: <575396.patch.b44c0c0b22ae@nixpkgs.nixlore.dev>
In-Reply-To: <575396@nixpkgs.nixlore.dev>
References: <575396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575396/commits/b44c0c0b22aeca8aec1b6cbc5820c976f1f4d1ff
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails in `staging` as:

> note: ...ld.bfd: cannot find -lsqlite3: No such file or directory
---
 pkgs/by-name/ze/zellij-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zellij-unwrapped/package.nix b/pkgs/by-name/ze/zellij-unwrapped/package.nix
index 9e00367bd95f..c68b21904540 100644
--- a/pkgs/by-name/ze/zellij-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zellij-unwrapped/package.nix
@@ -8,6 +8,7 @@
   curl,
   libssh2,
   openssl,
+  sqlite,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -52,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     curl
     libssh2
     openssl
+    sqlite
   ];
 
   nativeCheckInputs = [
