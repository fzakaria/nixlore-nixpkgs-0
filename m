From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprisence: 1.8.8 -> 1.9.2
Date: Sun, 22 Nov 2026 10:33:54 +0000
Message-ID: <591683.patch.e5541ceb072a@nixpkgs.nixlore.dev>
In-Reply-To: <591683@nixpkgs.nixlore.dev>
References: <591683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591683/commits/e5541ceb072a597a2667d6d837bc9da84e43ac43
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprisence/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
index 3a68bf13c680..76d354bee6d7 100644
--- a/pkgs/by-name/mp/mprisence/package.nix
+++ b/pkgs/by-name/mp/mprisence/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   pkg-config,
   dbus,
   openssl,
@@ -10,16 +11,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mprisence";
-  version = "1.8.8";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "lazykern";
     repo = "mprisence";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+TZnhA9z6duk7d9U2OBPlXJyrTFoVyKRIS35l6E62/c=";
+    hash = "sha256-NcHUEwAPfB1olyJ0D3fjpJcmgmMyew0hKAYPJpNFV+4=";
   };
 
-  cargoHash = "sha256-B3Z/GkHOy4R9hhRZtVIItHs6J6wQSNVv0KNGF2/NSlo=";
+  cargoHash = "sha256-9lVHV2R+Di4R2FAEhZ9IG0gsgBThLf9+oJEJLUJ/9ZM=";
+
+  # Required for some of the tests
+  __darwinAllowLocalNetworking = true;
+  nativeCheckInputs = [ cacert ];
 
   nativeBuildInputs = [ pkg-config ];
 
