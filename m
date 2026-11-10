From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-settings: add missing built input libgit2
Date: Tue, 10 Nov 2026 04:49:07 +0000
Message-ID: <585914.patch.7fb3c5f4fede@nixpkgs.nixlore.dev>
In-Reply-To: <585914@nixpkgs.nixlore.dev>
References: <585914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585914/commits/7fb3c5f4fedefbfdb244ff2193f027802bb9cc09
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index c864c72f6df0..90b6ea0e7417 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -2,6 +2,7 @@
   lib,
   pkg-config,
   rustPlatform,
+  libgit2,
   udev,
 
   src,
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-9ij55dKL6GAcSB+Dh5GsorjF5GWYvdeF1FHMKmT3R+8=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ udev ];
+  buildInputs = [
+    libgit2
+    udev
+  ];
 
   meta = {
     description = "DBus daemon for framework configuration";
