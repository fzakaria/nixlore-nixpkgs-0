From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rssguard: fix
Date: Thu, 17 Sep 2026 19:59:01 +0000
Message-ID: <564322.patch.f1ecb0388c12@nixpkgs.nixlore.dev>
In-Reply-To: <564322@nixpkgs.nixlore.dev>
References: <564322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564322/commits/f1ecb0388c12036d7749f90124ea04fe69fcd092
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #563621
---
 pkgs/by-name/rs/rssguard/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 481135aeb245..05d08dd9b9a8 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
+  # This string must have quotes around Release or the package will break!
+  # See https://github.com/NixOS/nixpkgs/issues/563621
+  cmakeBuildType = "\"Release\"";
+
   dontWrapGApps = true;
 
   preFixup = ''
