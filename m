From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: coerce CGO_ENABLED to int
Date: Sat, 14 Nov 2026 10:51:47 +0000
Message-ID: <588071.patch.c8e83706249b@nixpkgs.nixlore.dev>
In-Reply-To: <588071@nixpkgs.nixlore.dev>
References: <588071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588071/commits/c8e83706249b1c472e738cf132dfa7b4cb084343
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boolean environment variables aren't recognized by Go, so
setting this to a boolean meant the value was silently ignored.

Cocercing to an int in all cases fixes this issue and makes
comparisons within buildGoModule much easier to handle, not
needing to account for each case.
---
 pkgs/build-support/go/module.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..ade34537eba5 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -221,7 +221,18 @@ lib.extendMkDerivation {
 
         GOTOOLCHAIN = "local";
 
-        CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
+        CGO_ENABLED =
+          let
+            # Use Go's default when not defined, which is 1 by default on CGO-supported platforms
+            value = args.env.CGO_ENABLED or go.CGO_ENABLED;
+          in
+          # Coerce to int for simplicity in checking against
+          if lib.isBool value then
+            if value then 1 else 0
+          else if lib.isString value then
+            lib.toInt value
+          else
+            value;
 
         GOFLAGS = toString (
           GOFLAGS
