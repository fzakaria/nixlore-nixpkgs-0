From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/49] cwiid: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Fri, 30 Jan 2026 22:11:00 +0000
Message-ID: <485484.patch.56cee3b77f23@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484/commits/56cee3b77f232f301cb98f2ab54db18cecbdb497
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwiid/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwiid/package.nix b/pkgs/by-name/cw/cwiid/package.nix
index eccda1e63962..2d7391811e6e 100644
--- a/pkgs/by-name/cw/cwiid/package.nix
+++ b/pkgs/by-name/cw/cwiid/package.nix
@@ -45,8 +45,10 @@ stdenv.mkDerivation {
     flex
   ];
 
-  NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-  NIX_LDFLAGS = "-lbluetooth";
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+    NIX_LDFLAGS = "-lbluetooth";
+  };
 
   postInstall = ''
     # Some programs (for example, cabal-install) have problems with the double 0
