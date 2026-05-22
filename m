From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/42] coq-kernel: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:12 +0000
Message-ID: <522846.patch.01646a5b0494@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/01646a5b049496845784de62e48783a064366fb0
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coq-kernel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
index cd9966c52fd6..9b11f02bdce4 100644
--- a/pkgs/by-name/co/coq-kernel/package.nix
+++ b/pkgs/by-name/co/coq-kernel/package.nix
@@ -44,8 +44,8 @@ let
     in
     runCommand "coq-logos" { buildInputs = [ imagemagick ]; } ''
       mkdir -p $out
-      convert ${coq.src}/ide/${dir}/coq.png -resize 32x32 $out/logo-32x32.png
-      convert ${coq.src}/ide/${dir}/coq.png -resize 64x64 $out/logo-64x64.png
+      magick ${coq.src}/ide/${dir}/coq.png -resize 32x32 $out/logo-32x32.png
+      magick ${coq.src}/ide/${dir}/coq.png -resize 64x64 $out/logo-64x64.png
     '';
 
   launcher =
