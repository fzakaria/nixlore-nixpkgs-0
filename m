From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] wusel: treefmt
Date: Sat, 12 Sep 2026 04:36:05 +0000
Message-ID: <562467.patch.a1fe4aa3254a@nixpkgs.nixlore.dev>
In-Reply-To: <562467@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467/commits/a1fe4aa3254accf9e02ceb4eacc7fc88b5cdca85
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treefmt 1.5.0 reformats `++] ++ lib.optionals ...` onto its own line once
the LHS list wraps. Move it before `++`.
---
 pkgs/by-name/wu/wusel/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
index 4a1474bc3e04..7baea2ba21e0 100644
--- a/pkgs/by-name/wu/wusel/package.nix
+++ b/pkgs/by-name/wu/wusel/package.nix
@@ -33,7 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     # The Nautilus extension's Makefile pulls in gtk4's headers via pkg-config
     # (used for the GDK clipboard in the "copy internal link" action) but
     # deliberately does not link against it — Nautilus already has GTK loaded.
