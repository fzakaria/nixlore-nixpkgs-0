From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] testers.invalidateFetcherByDrvHash: take fixed-point arguments args
Date: Thu, 18 Dec 2025 01:01:00 +0000
Message-ID: <471851.patch.1548251cfab1@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851/commits/1548251cfab11a247501eb4e89d1f5b78e785c4b
X-GitHub-Login: ShamrockLee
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
