From: "SandaruKasa" <SandaruKasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: ffmpeg: enable `__structuredAttrs` for all versions
Date: Tue, 04 Aug 2026 20:38:39 +0000
Message-ID: <549284.patch.b22907c04974@nixpkgs.nixlore.dev>
In-Reply-To: <549284@nixpkgs.nixlore.dev>
References: <549284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549284/commits/b22907c0497433fa25e42250c303a3fbd85573c6
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 1fcc6d47ebf6..644c4348873d 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -838,7 +838,7 @@ stdenv.mkDerivation (
       in
       "remove-references-to ${lib.concatMapStringsSep " " (o: "-t ${o}") toStrip} config.h";
 
-    __structuredAttrs = versionAtLeast version "9";
+    __structuredAttrs = true;
     strictDeps = true;
 
     nativeBuildInputs = [
