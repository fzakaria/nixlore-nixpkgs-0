From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] zsnes: enable parallel building
Date: Wed, 11 Feb 2026 11:09:57 +0000
Message-ID: <489386.patch.1851854e5261@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/1851854e52615e334e13bd378da14c44b2cb5785
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/zsnes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
index 2d54b9ec752c..383e44be626a 100644
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ b/pkgs/applications/emulators/zsnes/default.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--enable-release" ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     function installIcon () {
         mkdir -p $out/share/icons/hicolor/$1/apps/
