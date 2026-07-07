From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] espeak-classic: add missing runHooks
Date: Tue, 07 Jul 2026 21:54:12 +0000
Message-ID: <539391.patch.f8734c8da9f8@nixpkgs.nixlore.dev>
In-Reply-To: <539391@nixpkgs.nixlore.dev>
References: <539391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539391/commits/f8734c8da9f810d7569be0e8fae201813571453f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espeak-classic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/es/espeak-classic/package.nix b/pkgs/by-name/es/espeak-classic/package.nix
index b2d68e2c24bf..ac183190ae49 100644
--- a/pkgs/by-name/es/espeak-classic/package.nix
+++ b/pkgs/by-name/es/espeak-classic/package.nix
@@ -31,8 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
   '');
 
   configurePhase = ''
+    runHook preConfigure
     cd src
     makeFlags="PREFIX=$out DATADIR=$out/share/espeak-data"
+    runHook postConfigure
   '';
 
   meta = {
