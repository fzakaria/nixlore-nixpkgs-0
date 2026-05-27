From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test
Date: Wed, 27 May 2026 19:22:10 +0000
Message-ID: <524972.patch.e053ab4420f7@nixpkgs.nixlore.dev>
In-Reply-To: <524972@nixpkgs.nixlore.dev>
References: <524972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524972/commits/e053ab4420f7e3910d99c53b93d59ad1be46c3d9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaper-reapack-extension/package.nix | 5 +++++
 pkgs/by-name/re/reaper-sws-extension/package.nix     | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/re/reaper-reapack-extension/package.nix b/pkgs/by-name/re/reaper-reapack-extension/package.nix
index 49c17b3d2f0b..4e9b192c8db8 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/package.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ "-Wno-dev" ];
 
+  env = {
+    AR = "${stdenv.cc.bintools.targetPrefix}ar";
+    RANLIB = "${stdenv.cc.bintools.targetPrefix}ranlib";
+  };
+
   meta = {
     description = "Package manager for REAPER";
     homepage = "https://reapack.com/";
diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
index 4cbaac605af1..91582e8e6211 100644
--- a/pkgs/by-name/re/reaper-sws-extension/package.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/package.nix
@@ -33,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ gtk3 ];
 
+  env = {
+    AR = "${stdenv.cc.bintools.targetPrefix}ar";
+    RANLIB = "${stdenv.cc.bintools.targetPrefix}ranlib";
+  };
+
   meta = {
     description = "Reaper Plugin Extension";
     longDescription = ''
