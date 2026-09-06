From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] weylus: fix invalid unstable version scheme
Date: Sun, 06 Sep 2026 18:08:17 +0000
Message-ID: <560625.patch.f5f4391d1d18@nixpkgs.nixlore.dev>
In-Reply-To: <560625@nixpkgs.nixlore.dev>
References: <560625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560625/commits/f5f4391d1d180857b2e1dd9a6c0b3c8e45d9feb0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weylus/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index da377e8620b1..7a4e071633a4 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -31,11 +31,12 @@
   typescript_5,
   wayland,
   libxkbcommon,
+  unstableGitUpdater,
 }:
 
 rustPlatform.buildRustPackage {
   pname = "weylus";
-  version = "unstable-2025-10-08";
+  version = "0.11.4-unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "H-M-H";
@@ -107,6 +108,10 @@ rustPlatform.buildRustPackage {
     ];
   };
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     description = "Use your tablet as graphic tablet/touch screen on your computer";
     mainProgram = "weylus";
