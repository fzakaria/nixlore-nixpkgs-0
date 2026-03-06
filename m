From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: enable mount feature on Linux (resolve #408706)
Date: Fri, 06 Mar 2026 17:35:11 +0000
Message-ID: <497280.patch.b9d479d49f64@nixpkgs.nixlore.dev>
In-Reply-To: <497280@nixpkgs.nixlore.dev>
References: <497280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497280/commits/b9d479d49f6426f7ccb1abc2a454c6a42b4ad87e
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustic/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 6818f7ce3b91..eb1ae2b51656 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   nix-update-script,
   tzdata,
+  fuse,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,8 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-osVyOFO+vHbcXEp44VH7XI8y4Ir8/IkCr/cF0FMPQvQ=";
 
+  buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "mount" ];
+  checkFeatures = lib.subtractLists [ "mount" ] finalAttrs.buildFeatures; # we do not want `mount` during unit tests because it breaks rustic's test snapshots
+
   nativeBuildInputs = [ installShellFiles ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ fuse ];
+
   nativeCheckInputs = [ tzdata ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
