From: "Carl Richard Theodor Schneider" <dev.github@crtified.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rlottie: add unstableGitUpdater
Date: Tue, 01 Sep 2026 16:49:32 +0000
Message-ID: <558851.patch.19bd61b69265@nixpkgs.nixlore.dev>
In-Reply-To: <558851@nixpkgs.nixlore.dev>
References: <558851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558851/commits/19bd61b69265b228297c4ed22406aa016643dd43
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rlottie/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index e62fc40d8929..8ad8e46f7e83 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  unstableGitUpdater,
   meson,
   ninja,
   pkg-config,
@@ -34,6 +35,10 @@ stdenv.mkDerivation {
     stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64
   ) "-U__ARM_NEON__";
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   meta = {
     homepage = "https://github.com/Samsung/rlottie";
     description = "Platform independent standalone c++ library for rendering vector based animations and art in realtime";
