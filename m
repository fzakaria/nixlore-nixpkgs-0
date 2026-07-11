From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ngrep: make use of lib.licenses
Date: Sat, 11 Jul 2026 11:56:27 +0000
Message-ID: <540728.patch.706cea05f9ed@nixpkgs.nixlore.dev>
In-Reply-To: <540728@nixpkgs.nixlore.dev>
References: <540728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540728/commits/706cea05f9ed688812eed033d1820227b2cf54fe
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrep/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ng/ngrep/package.nix b/pkgs/by-name/ng/ngrep/package.nix
index f0968740595b..0ea285cab87b 100644
--- a/pkgs/by-name/ng/ngrep/package.nix
+++ b/pkgs/by-name/ng/ngrep/package.nix
@@ -47,12 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
       more common packet sniffing tools, such as tcpdump and snoop.
     '';
     homepage = "https://github.com/jpr5/ngrep/";
-    license = {
-      shortName = "ngrep"; # BSD-style, see README.md and LICENSE
-      url = "https://github.com/jpr5/ngrep/blob/master/LICENSE";
-      free = true;
-      redistributable = true;
-    };
+    license = lib.licenses.AND [
+      lib.licenses.ngrep
+      lib.licenses.bsd3
+    ];
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = [ lib.maintainers.bjornfor ];
     mainProgram = "ngrep";
