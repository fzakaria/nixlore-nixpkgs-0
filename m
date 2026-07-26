From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepler: switch to finalAttrs, unstable-2023-07-1->1.0.1
Date: Sun, 26 Jul 2026 00:20:32 +0000
Message-ID: <545801.patch.bcec1cbcc935@nixpkgs.nixlore.dev>
In-Reply-To: <545801@nixpkgs.nixlore.dev>
References: <545801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545801/commits/bcec1cbcc935dbd58c7e1b35747ba719e6986cb6
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kepler/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ke/kepler/package.nix b/pkgs/by-name/ke/kepler/package.nix
index 3bd66dfa1c2c..ee4b14a5f742 100644
--- a/pkgs/by-name/ke/kepler/package.nix
+++ b/pkgs/by-name/ke/kepler/package.nix
@@ -8,18 +8,18 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kepler";
-  version = "unstable-2023-07-19";
+  version = "1.0.1";
 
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
@@ -42,4 +42,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "kepler";
   };
-}
+})
