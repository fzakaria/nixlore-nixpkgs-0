From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaacs: enable strictDeps
Date: Fri, 04 Dec 2026 08:40:31 +0000
Message-ID: <597417.patch.5f80b7435172@nixpkgs.nixlore.dev>
In-Reply-To: <597417@nixpkgs.nixlore.dev>
References: <597417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597417/commits/5f80b74351721f60090861b7a2db9fef61a48372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaacs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 3f5200e8168c..832b3df0f2a2 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -29,11 +29,18 @@ stdenv.mkDerivation (finalAttrs: {
     libgpg-error
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     bison
     flex
   ];
 
+  configureFlags = [
+    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
+    "--with-libgpg-error-prefix=${lib.getDev libgpg-error}"
+  ];
+
   meta = {
     homepage = "https://www.videolan.org/developers/libaacs.html";
     description = "Library to access AACS protected Blu-Ray disks";
