From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kmscon: fix autoPatchShebangs
Date: Thu, 04 Dec 2025 13:44:44 +0000
Message-ID: <467831.patch.146fc3a5c456@nixpkgs.nixlore.dev>
In-Reply-To: <467831@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831/commits/146fc3a5c45651e0eee7fbdd94e8771a3fcc26b9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 6b039e390d3e..61b7890b129d 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bash,
   meson,
   libtsm,
   systemdLibs,
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     systemdLibs
     libgbm
     check
+    # Needed for autoPatchShebangs when strictDeps = true
+    bash
   ];
 
   nativeBuildInputs = [
