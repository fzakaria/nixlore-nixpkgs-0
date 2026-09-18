From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] factor-lang: use lib.strings.escapeNixString
Date: Fri, 18 Sep 2026 18:58:50 +0000
Message-ID: <564688.patch.58928e217300@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/58928e217300a1483b6a1217cd294f74b3d12e96
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/factor-lang/wrapper.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
index 65cdf4ce50b0..748c816be0f9 100644
--- a/pkgs/development/compilers/factor-lang/wrapper.nix
+++ b/pkgs/development/compilers/factor-lang/wrapper.nix
@@ -47,9 +47,7 @@ let
     versionOlder
     versionAtLeast
     ;
-  # missing from lib/strings
-  escapeNixString = s: lib.escape [ "$" ] (builtins.toJSON s);
-  toFactorArgs = x: lib.concatStringsSep " " (map escapeNixString x);
+  toFactorArgs = x: lib.concatStringsSep " " (map lib.strings.escapeNixString x);
   defaultLibs = optionals enableDefaults [
     libogg
     libvorbis
