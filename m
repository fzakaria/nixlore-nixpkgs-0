From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] buildMozillaMach: adjust macos sdk patch range
Date: Sat, 09 Aug 2025 23:27:01 +0000
Message-ID: <432382.patch.f500b9f328b8@nixpkgs.nixlore.dev>
In-Reply-To: <432382@nixpkgs.nixlore.dev>
References: <432382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432382/commits/f500b9f328b8e776274aa32ebe0063d3a914bc51
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74587eb6453c97874c32a5407415200895a441c7)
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
