From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: fix by moving `cacert` to `propagatedBuildInputs`
Date: Thu, 31 Jul 2025 06:05:13 +0000
Message-ID: <429755.patch.deb1fc47d348@nixpkgs.nixlore.dev>
In-Reply-To: <429755@nixpkgs.nixlore.dev>
References: <429755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429755/commits/deb1fc47d3487da1ee329590f38a5d0a15c320a5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3138172663
---
 pkgs/build-support/php/builders/v1/hooks/default.nix | 6 ++++++
 pkgs/build-support/php/builders/v2/hooks/default.nix | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/build-support/php/builders/v1/hooks/default.nix b/pkgs/build-support/php/builders/v1/hooks/default.nix
index 20c81442c834..bfc0511ce569 100644
--- a/pkgs/build-support/php/builders/v1/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v1/hooks/default.nix
@@ -19,6 +19,8 @@ in
     name = "composer-repository-hook.sh";
     propagatedNativeBuildInputs = [
       jq
+    ];
+    propagatedBuildInputs = [
       cacert
     ];
     substitutions = {
@@ -30,6 +32,8 @@ in
     name = "composer-install-hook.sh";
     propagatedNativeBuildInputs = [
       jq
+    ];
+    propagatedBuildInputs = [
       cacert
     ];
     substitutions = {
@@ -44,6 +48,8 @@ in
     name = "composer-with-plugin-vendor-hook.sh";
     propagatedNativeBuildInputs = [
       jq
+    ];
+    propagatedBuildInputs = [
       cacert
     ];
     substitutions = {
diff --git a/pkgs/build-support/php/builders/v2/hooks/default.nix b/pkgs/build-support/php/builders/v2/hooks/default.nix
index 093cea6fd197..b361b8060830 100644
--- a/pkgs/build-support/php/builders/v2/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v2/hooks/default.nix
@@ -19,6 +19,8 @@ in
     name = "composer-vendor-hook.sh";
     propagatedNativeBuildInputs = [
       jq
+    ];
+    propagatedBuildInputs = [
       cacert
     ];
     substitutions = {
@@ -30,6 +32,8 @@ in
     name = "composer-install-hook.sh";
     propagatedNativeBuildInputs = [
       jq
+    ];
+    propagatedBuildInputs = [
       cacert
     ];
     substitutions = {
