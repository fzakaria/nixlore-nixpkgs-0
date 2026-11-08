From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bugstalker: use system oniguruma, enable __structuredAttrs
Date: Sun, 08 Nov 2026 22:12:07 +0000
Message-ID: <585144.patch.671330bee043@nixpkgs.nixlore.dev>
In-Reply-To: <585144@nixpkgs.nixlore.dev>
References: <585144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585144/commits/671330bee043aefae71aa41085e7b5b59f122f81
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bugstalker/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bu/bugstalker/package.nix b/pkgs/by-name/bu/bugstalker/package.nix
index 5d9496553bdf..e8fe90fb5054 100644
--- a/pkgs/by-name/bu/bugstalker/package.nix
+++ b/pkgs/by-name/bu/bugstalker/package.nix
@@ -3,12 +3,16 @@
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
+  pkg-config,
+  oniguruma,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bugstalker";
   version = "0.4.7";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "godzie44";
     repo = "BugStalker";
@@ -21,6 +25,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests require rustup.
   doCheck = false;
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ oniguruma ];
+
   nativeInstallCheckHook = [ versionCheckHook ];
   doInstallCheck = true;
 
