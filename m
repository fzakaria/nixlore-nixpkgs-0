From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] koodo-reader: add updateScript
Date: Mon, 17 Nov 2025 07:40:23 +0000
Message-ID: <462504.patch.03913be01a5d@nixpkgs.nixlore.dev>
In-Reply-To: <462504@nixpkgs.nixlore.dev>
References: <462504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462504/commits/03913be01a5d1319ad1ab7aaf6a2d8ad5cc052c5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koodo-reader/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
index 34644fbbf6b9..ecc4bad614df 100644
--- a/pkgs/by-name/ko/koodo-reader/package.nix
+++ b/pkgs/by-name/ko/koodo-reader/package.nix
@@ -15,6 +15,8 @@
   xcbuild,
 
   electron_37,
+
+  nix-update-script,
 }:
 
 let
@@ -134,6 +136,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/troyeguo/koodo-reader/releases/tag/${finalAttrs.src.tag}";
     description = "Cross-platform ebook reader";
