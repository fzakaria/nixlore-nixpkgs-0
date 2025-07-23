From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nudoku: fix build
Date: Wed, 23 Jul 2025 06:48:15 +0000
Message-ID: <427658.patch.43a1bc0aec0c@nixpkgs.nixlore.dev>
In-Reply-To: <427658@nixpkgs.nixlore.dev>
References: <427658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427658/commits/43a1bc0aec0c6ae62065825a8c5269b334ce3b35
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nudoku/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/nu/nudoku/package.nix b/pkgs/by-name/nu/nudoku/package.nix
index ca038ba13fd0..650eac8b4acf 100644
--- a/pkgs/by-name/nu/nudoku/package.nix
+++ b/pkgs/by-name/nu/nudoku/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   gettext,
@@ -19,6 +20,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-aOtP23kNd15DdV6on7o80QnEf0CiUBubHfFE8M1mhg0=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/jubalh/nudoku/commit/c5fd9156d2d1f2c95a5d87b07adeaee90a7f911d.patch?full_index=1";
+      hash = "sha256-nvLKAUCDY3fQWjybVX8DaMBdk5CaegRRb/ENTI9kJ9k=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
