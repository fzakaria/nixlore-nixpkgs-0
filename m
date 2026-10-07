From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] releaseTools.rpmBuild: don't pass lib to the derivation
Date: Wed, 07 Oct 2026 21:28:59 +0000
Message-ID: <571506.patch.19ddc21cb1a4@nixpkgs.nixlore.dev>
In-Reply-To: <571506@nixpkgs.nixlore.dev>
References: <571506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571506/commits/19ddc21cb1a436524139bc54d411ddfa86762cb1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib became an argument in cdb39a86e0dd7, but it was never removed from
the attributes handed to vmTools.buildRPM, so every rpmBuild failed to
evaluate with "cannot coerce a set to a string". debBuild already
removes it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/release/rpm-build.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/release/rpm-build.nix b/pkgs/build-support/release/rpm-build.nix
index ee50f0a1e63b..896c7e6324e7 100644
--- a/pkgs/build-support/release/rpm-build.nix
+++ b/pkgs/build-support/release/rpm-build.nix
@@ -12,7 +12,10 @@
 
 vmTools.buildRPM (
 
-  removeAttrs args [ "vmTools" ]
+  removeAttrs args [
+    "vmTools"
+    "lib"
+  ]
   //
 
     {
