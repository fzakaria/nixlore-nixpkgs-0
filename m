From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] gts: fix Darwin build by setting -std=gnu17
Date: Tue, 07 Apr 2026 03:45:25 +0000
Message-ID: <507470.patch.742257e6d2c7@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/742257e6d2c77df2072b617e2ee7c439d70c9131
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autotools bump has meant various packages are being built with
-std=gnu23, often for the first time. I haven't nailed down the exact
cause of the breakage, but it's not terribly surprising that code from
2006 isn't coping, so just set it to gnu17 instead.
---
 pkgs/by-name/gt/gts/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gt/gts/package.nix b/pkgs/by-name/gt/gts/package.nix
index 2e05fa7cc678..849bcd18c0b2 100644
--- a/pkgs/by-name/gt/gts/package.nix
+++ b/pkgs/by-name/gt/gts/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ gettext ];
   propagatedBuildInputs = [ glib ];
 
+  env = {
+    # Doesn't build on Darwin with -std=gnu23. Apply uniformly as C standard target is something unlikely to vary across platforms.
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   doCheck = false; # fails with "permission denied"
 
   preBuild = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
