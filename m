From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abook: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Thu, 23 Apr 2026 23:05:45 +0000
Message-ID: <512942.patch.6c47f844208d@nixpkgs.nixlore.dev>
In-Reply-To: <512942@nixpkgs.nixlore.dev>
References: <512942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512942/commits/6c47f844208dfc136177005818c4787d419b74eb
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ab/abook/package.nix b/pkgs/by-name/ab/abook/package.nix
index ff2c1e3522c9..3f34105a7b23 100644
--- a/pkgs/by-name/ab/abook/package.nix
+++ b/pkgs/by-name/ab/abook/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   meta = {
     homepage = "http://abook.sourceforge.net/";
     description = "Text-based addressbook program designed to use with mutt mail client";
