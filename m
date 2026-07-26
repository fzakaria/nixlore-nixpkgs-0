From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepler: unstable-2023-07-19 -> 1.0.1, modernize
Date: Sun, 26 Jul 2026 19:13:12 +0000
Message-ID: <546036.patch.23d01238ad15@nixpkgs.nixlore.dev>
In-Reply-To: <546036@nixpkgs.nixlore.dev>
References: <546036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546036/commits/23d01238ad15e8e90e5e1b38cab3f81517635eb6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ke/kepler/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/kepler/package.nix b/pkgs/by-name/ke/kepler/package.nix
index 3bd66dfa1c2c..afdab4fa65fe 100644
--- a/pkgs/by-name/ke/kepler/package.nix
+++ b/pkgs/by-name/ke/kepler/package.nix
@@ -8,18 +8,20 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kepler";
-  version = "unstable-2023-07-19";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Exein-io";
     repo = "kepler";
-    rev = "9f4f9c617f2477850ed70f1b1d7387807c35d26c";
-    hash = "sha256-jmQ88flSMrS0CB7GNj1Ee60HZgroDKTwLk0i/kg6gVM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oRcd9VpusHFfLulNTsjrb9+cMUwRCFmF8i50+HNBZSc=";
   };
 
-  cargoHash = "sha256-5ORjyzCkX3j62pL4S8CqSXExZUjTIO0db99oIuczEY0=";
+  cargoHash = "sha256-waV73sR/M6WMkl6GaQGW1ZEIIiiFo3S+rLY2ykmY40Q=";
 
   nativeBuildInputs = [
     pkg-config
@@ -42,4 +44,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "kepler";
   };
-}
+})
