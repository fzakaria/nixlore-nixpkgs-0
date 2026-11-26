From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpg123: enable strictDeps
Date: Thu, 26 Nov 2026 11:26:15 +0000
Message-ID: <593579.patch.8c1520aaa761@nixpkgs.nixlore.dev>
In-Reply-To: <593579@nixpkgs.nixlore.dev>
References: <593579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593579/commits/8c1520aaa7613c7bfcd3faab4ada3255707a2d37
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpg123/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpg123/package.nix b/pkgs/by-name/mp/mpg123/package.nix
index 538daa4a574d..6bae52ba4e06 100644
--- a/pkgs/by-name/mp/mpg123/package.nix
+++ b/pkgs/by-name/mp/mpg123/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withJack [ libjack2 ]
   );
 
+  strictDeps = true;
+
   configureFlags =
     lib.optionals (!libOnly) [
       "--with-audio=${
