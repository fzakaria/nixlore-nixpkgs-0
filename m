From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flare-signal: enable strictDeps, move protobuf to nativeBuildInputs
Date: Tue, 10 Nov 2026 21:02:24 +0000
Message-ID: <586393.patch.eacec78bd57b@nixpkgs.nixlore.dev>
In-Reply-To: <586393@nixpkgs.nixlore.dev>
References: <586393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586393/commits/eacec78bd57b152fe23442edded28a744d9dd6a4
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare-signal/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index c718f46d36d0..9989caa7254b 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
   version = "0.22.8";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
@@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     cargo
     rustc
+    protobuf
   ];
 
   buildInputs = [
@@ -62,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libspelling
     openssl
-    protobuf
     sqlcipher
     sqlite
 
