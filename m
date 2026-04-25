From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] srm: Add CFLAGS config
Date: Sat, 25 Apr 2026 02:53:34 +0000
Message-ID: <513252.patch.f14925dad5b2@nixpkgs.nixlore.dev>
In-Reply-To: <513252@nixpkgs.nixlore.dev>
References: <513252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513252/commits/f14925dad5b267b658246c3d6958437fbd7f5db5
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address #511329 (Darwin regressions from autoconf update)
---
 pkgs/by-name/sr/srm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/srm/package.nix b/pkgs/by-name/sr/srm/package.nix
index 55c7863e739b..3ed2d296751e 100644
--- a/pkgs/by-name/sr/srm/package.nix
+++ b/pkgs/by-name/sr/srm/package.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
 
   patches = [ ./fix-output-in-verbose-mode.patch ];
   nativeBuildInputs = [ autoreconfHook ];
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
 
   meta = {
     description = "Delete files securely";
