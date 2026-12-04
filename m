From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgme: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:00:47 +0000
Message-ID: <597394.patch.98a62b4d5e80@nixpkgs.nixlore.dev>
In-Reply-To: <597394@nixpkgs.nixlore.dev>
References: <597394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597394/commits/98a62b4d5e8032d5ce1b872c5d30c3a0442e5507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index 427ff1970109..b3414fa9c65a 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -49,6 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./LFS64.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     gnupg
@@ -73,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-fixed-path=${gnupg}/bin"
     "--with-libgpg-error-prefix=${libgpg-error.dev}"
     "--with-libassuan-prefix=${libassuan.dev}"
+    # Man page generator, which configure does not find in PATH
+    "YAT2M=${buildPackages.libgpg-error.dev}/bin/yat2m"
   ]
   # Tests will try to communicate with gpg-agent instance via a UNIX socket
   # which has a path length limit. Nix on darwin is using a build directory
