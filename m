From: "Al McElrath" <hello@yrns.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lan-mouse: 0.10.0 -> 0.11.0
Date: Thu, 18 Jun 2026 00:56:32 +0000
Message-ID: <532838.patch.83d06f84aefe@nixpkgs.nixlore.dev>
In-Reply-To: <532838@nixpkgs.nixlore.dev>
References: <532838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532838/commits/83d06f84aefe9658990293f640a7776076a28a88
X-GitHub-Login: yrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lan-mouse/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
index 97acca9f355b..0c086a58ef8a 100644
--- a/pkgs/by-name/la/lan-mouse/package.nix
+++ b/pkgs/by-name/la/lan-mouse/package.nix
@@ -14,24 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lan-mouse";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "feschber";
     repo = "lan-mouse";
     rev = "v${version}";
-    hash = "sha256-ofiNgJbmf35pfRvZB3ZmMkCJuM7yYgNL+Dd5mZZqyNk=";
-  };
-
-  # lan-mouse uses `git` to determine the version at build time and
-  # has Cargo set the `GIT_DESCRIBE` environment variable. To improve
-  # build reproducibility, we define the variable based on the package
-  # version instead.
-  prePatch = ''
-    rm build.rs
-  '';
-  env = {
-    GIT_DESCRIBE = "${version}-nixpkgs";
+    hash = "sha256-6EqA9WfiukOymUT4FkNdMvzmFKByW0LLoI/9sv4TzBU=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +36,7 @@ rustPlatform.buildRustPackage rec {
     libxtst
   ];
 
-  cargoHash = "sha256-+UXRBYfbkb114mwDGj36oG5ZT3TQtcEzsbyZvtWTMxM=";
+  cargoHash = "sha256-Lxs0qWvNAv4KCeJ+cDBYBzwlbJfQJshcxPRdg9w0szc=";
 
   postInstall = ''
     install -Dm444 de.feschber.LanMouse.desktop -t $out/share/applications
