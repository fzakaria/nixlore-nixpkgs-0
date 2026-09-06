From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libiberty: enable strictDeps
Date: Sun, 06 Sep 2026 16:25:34 +0000
Message-ID: <560597.patch.5c0d7df84e85@nixpkgs.nixlore.dev>
In-Reply-To: <560597@nixpkgs.nixlore.dev>
References: <560597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560597/commits/5c0d7df84e85f9b6920cd3676d88dd06c1940db1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiberty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
index 3617d801654d..6f0441861a89 100644
--- a/pkgs/by-name/li/libiberty/package.nix
+++ b/pkgs/by-name/li/libiberty/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation {
     substituteInPlace ../config.guess --replace-fail /usr/bin/uname uname
   '';
 
+  strictDeps = true;
+
   configureFlags = [ "--enable-install-libiberty" ] ++ lib.optional (!staticBuild) "--enable-shared";
 
   postInstall = lib.optionalString (!staticBuild) ''
