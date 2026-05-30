From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gtk-server: remove unused configurationOptions
Date: Sat, 30 May 2026 19:35:00 +0000
Message-ID: <526095.patch.574ab12c16e1@nixpkgs.nixlore.dev>
In-Reply-To: <526095@nixpkgs.nixlore.dev>
References: <526095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526095/commits/574ab12c16e1d653f55f035d41f9a1565c0f5c7c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a typo for `configureFlags` and was never used?

After removing it the build still reports `Use GTK 3.x backend: YES`,
so I suppose it would just pick up whichever version of gtk we provided anyway.
---
 pkgs/by-name/gt/gtk-server/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-server/package.nix b/pkgs/by-name/gt/gtk-server/package.nix
index 1c45fa07bbc1..1071eef1a5d7 100644
--- a/pkgs/by-name/gt/gtk-server/package.nix
+++ b/pkgs/by-name/gt/gtk-server/package.nix
@@ -32,8 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
   ];
 
-  configureOptions = [ "--with-gtk3" ];
-
   meta = {
     homepage = "http://www.gtk-server.org/";
     description = "Gtk-server for interpreted GUI programming";
