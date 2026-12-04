From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memento: replace dependency on mpv by mpv-unwrapped
Date: Fri, 04 Dec 2026 01:34:56 +0000
Message-ID: <597292.patch.df9b453121e3@nixpkgs.nixlore.dev>
In-Reply-To: <597292@nixpkgs.nixlore.dev>
References: <597292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597292/commits/df9b453121e3c5ff8ec0dda430ab36637baeb237
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to reduce closure
See https://github.com/NixOS/nixpkgs/issues/596480
---
 pkgs/by-name/me/memento/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memento/package.nix b/pkgs/by-name/me/memento/package.nix
index 0a46af1af402..a33f0c9d6d75 100644
--- a/pkgs/by-name/me/memento/package.nix
+++ b/pkgs/by-name/me/memento/package.nix
@@ -8,7 +8,7 @@
   sqlite,
   json_c,
   libzip,
-  mpv,
+  mpv-unwrapped,
   yt-dlp,
   makeWrapper,
   withOcr ? false,
@@ -80,12 +80,11 @@ stdenv.mkDerivation (finalAttrs: {
     json_c
     libzip
     qt6Packages.qcoro
+    mpv-unwrapped
   ]
 
   ++ lib.optionals withOcr [ libmocr ];
 
-  propagatedBuildInputs = [ mpv ];
-
   preFixup =
     let
       pyEnv = python3.withPackages (p: [
