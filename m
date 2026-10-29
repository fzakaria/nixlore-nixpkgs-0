From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bottles{-, unwrapped}: add withLsfgVk override flag
Date: Thu, 29 Oct 2026 18:28:24 +0000
Message-ID: <580630.patch.db1270709746@nixpkgs.nixlore.dev>
In-Reply-To: <580630@nixpkgs.nixlore.dev>
References: <580630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580630/commits/db1270709746de2abc90c0fd8c74dab0655ba4ed
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 1 +
 pkgs/by-name/bo/bottles/package.nix           | 5 +++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 6b315c6ee73c..cdf01c20fd94 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -34,6 +34,7 @@
   nix-update-script,
   removeWarningPopup ? false,
   withObsVkCapture ? false,
+  withLsfgVk ? false,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 3ee4cbfe7396..83cd9cd0cab6 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -6,6 +6,7 @@
   extraLibraries ? pkgs: [ ],
   removeWarningPopup ? false,
   withObsVkCapture ? false,
+  withLsfgVk ? false,
 }:
 
 let
@@ -18,12 +19,12 @@ let
       pkgs:
       with pkgs;
       [
-        (bottles-unwrapped.override { inherit removeWarningPopup withObsVkCapture; })
+        (bottles-unwrapped.override { inherit removeWarningPopup withObsVkCapture withLsfgVk; })
         # This only allows to enable the toggle, vkBasalt won't work if not installed with environment.systemPackages (or nix-env)
         # See https://github.com/bottlesdevs/Bottles/issues/2401
         vkbasalt
-        lsfg-vk
       ]
+      ++ lib.optional withLsfgVk lsfg-vk
       ++ extraPkgs pkgs;
 
     multiPkgs =
