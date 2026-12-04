From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parted: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:19:04 +0000
Message-ID: <597407.patch.cb1437c2d76d@nixpkgs.nixlore.dev>
In-Reply-To: <597407@nixpkgs.nixlore.dev>
References: <597407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597407/commits/cb1437c2d76daacd89df1fc241bc0e5c5136fa4d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parted/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
index 48a129ac418f..80db79a9e815 100644
--- a/pkgs/by-name/pa/parted/package.nix
+++ b/pkgs/by-name/pa/parted/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     lvm2
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
@@ -51,8 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doCheck = !stdenv.hostPlatform.isMusl; # translation test
-  nativeCheckInputs = [
+  checkInputs = [
     check
+  ];
+  nativeCheckInputs = [
     dosfstools
     e2fsprogs
     perl
