From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] keybase: migrate to finalAttrs and structured attrs
Date: Sat, 13 Jun 2026 14:34:24 +0000
Message-ID: <531385.patch.c008859726ea@nixpkgs.nixlore.dev>
In-Reply-To: <531385@nixpkgs.nixlore.dev>
References: <531385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531385/commits/c008859726ea4ce343e86eb9de2653dbf86aa9d6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactors the keybase derivation to follow current Nixpkgs
conventions:

- Replace `rec` with a `finalAttrs: { ... }` lambda.
- Use `tag = "v${finalAttrs.version}"` instead of `rev = "v${version}"`.
- Enable `strictDeps` and `structuredAttrs` for cleaner dependency
  boundaries and improved evaluation consistency.
- No functional changes to the resulting keybase package; this is a
  structural modernization aligned with buildGoModule best practices.
---
 pkgs/tools/security/keybase/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index 0053edce69e9..f27e92ace0b4 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -6,7 +6,7 @@
   gnupg,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "keybase";
   version = "6.5.1";
 
@@ -21,11 +21,14 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "keybase";
     repo = "client";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-B3vedsxQM4FDZVpkMKR67DF7FtaTPhGIJ1e2lViKYzg=";
   };
   vendorHash = "sha256-uw1tiaYoMpMXCYt5bPL5OBbK09PJmAQYQDrDwuPShxU=";
 
+  strictDeps = true;
+  structuredAttrs = true;
+
   patches = [
     (replaceVars ./fix-paths-keybase.patch {
       gpg = "${gnupg}/bin/gpg";
@@ -52,4 +55,4 @@ buildGoModule rec {
     ];
     license = lib.licenses.bsd3;
   };
-}
+})
