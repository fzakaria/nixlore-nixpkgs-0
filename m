From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surgescript: fix build with cmake4
Date: Sun, 12 Oct 2025 15:23:57 +0000
Message-ID: <451373.patch.601aeb9233c0@nixpkgs.nixlore.dev>
In-Reply-To: <451373@nixpkgs.nixlore.dev>
References: <451373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451373/commits/601aeb9233c07e13b13ba2db5dbcb0cdb4d4e5a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surgescript/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/su/surgescript/package.nix b/pkgs/by-name/su/surgescript/package.nix
index f6e94b484a83..2df7182faab7 100644
--- a/pkgs/by-name/su/surgescript/package.nix
+++ b/pkgs/by-name/su/surgescript/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   versionCheckHook,
@@ -19,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-m6H9cyoUY8Mgr0FDqPb98PRJTgF7DgSa+jC+EM0TDEw=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/alemart/surgescript/commit/21a9c0696d592b7cc21e07db828fb93a12c95a7e.patch?full_index=1";
+      hash = "sha256-d0l0xSrhJPIE5dMpEHdRlAMaD3f9x1IGBUpvjcMwDMs=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
