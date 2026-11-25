From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bintools-wrapper: resolve musl dynamicLinker using muslArch
Date: Wed, 25 Nov 2026 16:10:05 +0000
Message-ID: <593146.patch.55ed58c93b09@nixpkgs.nixlore.dev>
In-Reply-To: <593146@nixpkgs.nixlore.dev>
References: <593146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146/commits/55ed58c93b09c587c1e3d13532ed54e049f86758
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/build-support/bintools-wrapper/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..1f0d71596dcf 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -114,6 +114,8 @@ let
   dynamicLinker =
     if sharedLibraryLoader == null then
       ""
+    else if targetPlatform.libc == "musl" && targetPlatform.muslArch != null then
+      "${sharedLibraryLoader}/lib/ld-musl-${targetPlatform.muslArch}.so.1"
     else if targetPlatform.libc == "musl" then
       "${sharedLibraryLoader}/lib/ld-musl-*"
     else if targetPlatform.libc == "uclibc" then
