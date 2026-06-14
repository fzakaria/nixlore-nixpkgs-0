From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib.systems.architectures: Add Freescale / NXP CPUs
Date: Sun, 14 Jun 2026 23:39:16 +0000
Message-ID: <531816.patch.bf3123d373f4@nixpkgs.nixlore.dev>
In-Reply-To: <531816@nixpkgs.nixlore.dev>
References: <531816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531816/commits/bf3123d373f45869a977da756d670ac4b56fe8f9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

POWER7, but don't have AltiVec or VSX, so they may run into issues.
---
 lib/systems/architectures.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
index c4cef1ffbf81..ce50f11252b3 100644
--- a/lib/systems/architectures.nix
+++ b/lib/systems/architectures.nix
@@ -399,6 +399,13 @@ rec {
       "altivec"
       "vsx"
     ];
+    e5500 = [
+      # v2.06, but does not implement AltiVec or VSX
+    ];
+    e6500 = [
+      "altivec"
+      # v2.06, but does not implement VSX
+    ];
     # Power ISA v2.07
     power8 = [
       "altivec"
@@ -599,6 +606,8 @@ rec {
       "power5+" = withInferiors [ "power5" ];
       power6 = withInferiors [ "power5+" ];
       power7 = withInferiors [ "power6" ];
+      e5500 = withInferiors [ "power4" ]; # does not have POWER7's usual extensions
+      e6500 = withInferiors [ "power5+" ]; # does not have POWER7's usual extensions
       power8 = withInferiors [ "power7" ];
       power9 = withInferiors [ "power8" ];
       power10 = withInferiors [ "power9" ];
