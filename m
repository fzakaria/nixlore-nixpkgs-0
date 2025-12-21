From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] testers.invalidateFetcherByDrvHash: take fixed-point arguments args
Date: Sun, 21 Dec 2025 16:04:15 +0000
Message-ID: <472992.patch.1548251cfab1@nixpkgs.nixlore.dev>
In-Reply-To: <472992@nixpkgs.nixlore.dev>
References: <472992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472992/commits/1548251cfab11a247501eb4e89d1f5b78e785c4b
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 6b33c4d2077e..4dca26274747 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -132,6 +132,7 @@
   invalidateFetcherByDrvHash =
     f: args:
     let
+      optionalFix = if lib.isFunction args then lib.id else lib.fix;
       unsalted = f args;
       drvPath = unsalted.drvPath;
       # It's safe to discard the context, because we don't access the path.
@@ -144,7 +145,7 @@
         else
           { name = saltName args.name or "source"; };
       # New derivation incorporating the original drv hash in the name
-      saltedByArgs = f (args // getSaltedNames args);
+      saltedByArgs = f (optionalFix (lib.extends (lib.toExtension getSaltedNames) (lib.toFunction args)));
       saltedByOverrideAttrs = unsalted.overrideAttrs (previousAttrs: getSaltedNames previousAttrs);
       saltedByOverrideAttrsForced = unsalted.overrideAttrs (previousAttrs: {
         name = saltName unsalted.name;
