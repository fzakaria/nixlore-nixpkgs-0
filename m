From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: make name optional
Date: Tue, 30 Sep 2025 16:29:00 +0000
Message-ID: <447526.patch.19f546749c67@nixpkgs.nixlore.dev>
In-Reply-To: <447526@nixpkgs.nixlore.dev>
References: <447526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447526/commits/19f546749c67a741a9a5770ad93417a4d7116911
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/build-support/buildenv/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 5996239a16b4..e694a9b838e1 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -17,7 +17,11 @@ in
 
 lib.makeOverridable (
   {
-    name,
+    name ? lib.throwIf (
+      pname == null || version == null
+    ) "buildEnv: expect arguments 'pname' and 'version' or 'name'" "${pname}-${version}",
+    pname ? null,
+    version ? null,
 
     # The manifest file (if any).  A symlink $out/manifest will be
     # created to it.
@@ -60,8 +64,6 @@ lib.makeOverridable (
 
     passthru ? { },
     meta ? { },
-    pname ? null,
-    version ? null,
   }:
   let
     chosenOutputs = map (drv: {
