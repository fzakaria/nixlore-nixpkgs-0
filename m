From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] buildMozillaMach: revert apple SDK bump to 26.1
Date: Sat, 03 Jan 2026 20:21:49 +0000
Message-ID: <476689.patch.dd7289196321@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/dd7289196321cecae1441301a19348a1ce917b28
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our SDK version is still 26.0. Upstream bumped it proactively because of
artifact availability concerns, not because a patch needed it.

https://bugzilla.mozilla.org/show_bug.cgi?id=1998070#c0

Fixes #468479

(cherry picked from commit 7a4158692e54b53ec98fc4c5a054bcc263d250e3)
---
 pkgs/build-support/build-mozilla-mach/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 040dafe9ac7b..fd7ae4e1cfad 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -45,6 +45,7 @@ in
   pkgs,
   stdenv,
   patchelf,
+  fetchpatch,
 
   # build time
   autoconf,
@@ -325,6 +326,15 @@ buildStdenv.mkDerivation {
         [
           ./142-relax-apple-sdk.patch
         ]
+    ++
+      # Revert apple sdk bump to 26.1
+      lib.optionals (lib.versionAtLeast version "146" && lib.versionOlder apple-sdk_26.version "26.1") [
+        (fetchpatch {
+          url = "https://github.com/mozilla-firefox/firefox/commit/c1cd0d56e047a40afb2a59a56e1fd8043e448e05.patch";
+          hash = "sha256-bFHLy3b0jOcROqltIwHwSAqWYve8OZHbiPMOdhLUCLc=";
+          revert = true;
+        })
+      ]
     ++ extraPatches;
 
   postPatch = ''
