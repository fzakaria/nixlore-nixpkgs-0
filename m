From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: adjust macos sdk patch range
Date: Wed, 06 Aug 2025 03:00:34 +0000
Message-ID: <431334.patch.74587eb6453c@nixpkgs.nixlore.dev>
In-Reply-To: <431334@nixpkgs.nixlore.dev>
References: <431334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431334/commits/74587eb6453c97874c32a5407415200895a441c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-mozilla-mach/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 84f140ef0998..43928cdccb2d 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -316,10 +316,10 @@ buildStdenv.mkDerivation {
       # https://hg-edge.mozilla.org/mozilla-central/rev/aa8a29bd1fb9
       ./139-wayland-drag-animation.patch
     ]
-    ++ lib.optionals (lib.versionAtLeast version "139" && lib.versionOlder version "142") [
+    ++ lib.optionals (lib.versionAtLeast version "139" && lib.versionOlder version "141.0.2") [
       ./139-relax-apple-sdk.patch
     ]
-    ++ lib.optionals (lib.versionAtLeast version "142") [
+    ++ lib.optionals (lib.versionAtLeast version "141.0.2") [
       ./142-relax-apple-sdk.patch
     ]
     ++ lib.optionals (lib.versionOlder version "139") [
