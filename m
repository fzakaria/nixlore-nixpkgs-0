From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openapv: add ffmpeg-headless as a test
Date: Wed, 07 Oct 2026 17:41:04 +0000
Message-ID: <571443.patch.988907011abd@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443/commits/988907011abdcfeceaa2001ebb3b0ad65ad502ac
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the most important openapv dependant, so let's build it as a
test. No-op in terms of CI since we're already building this for a bunch
of other packages.
---
 pkgs/by-name/op/openapv/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openapv/package.nix b/pkgs/by-name/op/openapv/package.nix
index 31d2c44aa375..b9147f8ba2e6 100644
--- a/pkgs/by-name/op/openapv/package.nix
+++ b/pkgs/by-name/op/openapv/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   cmake,
   nix-update-script,
+  ffmpeg-headless,
 }:
 let
   # Requires an /etc/os-release file, so we override it with this.
@@ -28,7 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  passthru.updateScript = nix-update-script { };
+  doCheck = true;
+
+  passthru = {
+    tests = { inherit ffmpeg-headless; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     changelog = "https://github.com/AcademySoftwareFoundation/openapv/releases/tag/v${finalAttrs.version}";
