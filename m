From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fceux-qt6: fix transitive dependency issue with glvnd
Date: Sat, 19 Sep 2026 16:48:48 +0000
Message-ID: <564980.patch.f6834e36c33e@nixpkgs.nixlore.dev>
In-Reply-To: <564980@nixpkgs.nixlore.dev>
References: <564980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564980/commits/f6834e36c33e99f1716b2e6c7359381135424e17
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/fc/fceux/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 2b124430ebdb..0e8f1f34f995 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     x264
   ];
 
+  cmakeFlags = [ "-DGLVND=1" ];
+
   strictDeps = true;
 
   postInstall = ''
