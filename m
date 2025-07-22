From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: don't throw without aliases
Date: Tue, 22 Jul 2025 06:20:32 +0000
Message-ID: <427343.patch.d4ccf7fb7b48@nixpkgs.nixlore.dev>
In-Reply-To: <427343@nixpkgs.nixlore.dev>
References: <427343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427343/commits/d4ccf7fb7b481f8420ef66ed927da1cc8dcb438c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI needs ugly workarounds to catch a `throw` on unsupported platforms.
If aliases are disabled, as is the case in CI, we simply return `null`
for this leaf package. This will ignore it for CI purposes, while still
giving a proper error message for end users.

(cherry picked from commit 7c77a0fa4f3c8576a6a396339a724586a45f55c5)
---
 .../compilers/opensmalltalk-vm/default.nix          | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index e84ec1175514..7617b7ce877b 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   stdenv,
   lib,
   fetchFromGitHub,
@@ -190,7 +191,11 @@ let
 
   platform = stdenv.targetPlatform.system;
 in
-vmsByPlatform.${platform} or (throw (
-  "Unsupported platform ${platform}: only the following platforms are supported: "
-  + builtins.toString (builtins.attrNames vmsByPlatform)
-))
+if (!config.allowAliases && !(vmsByPlatform ? platform)) then
+  # Don't throw without aliases to not break CI.
+  null
+else
+  vmsByPlatform.${platform} or (throw (
+    "Unsupported platform ${platform}: only the following platforms are supported: "
+    + builtins.toString (builtins.attrNames vmsByPlatform)
+  ))
