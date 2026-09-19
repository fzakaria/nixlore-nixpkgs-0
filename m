From: "Jameel Al-Aziz" <jameel@bastion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-mockery{,_2}: use buildGo127Module
Date: Sat, 19 Sep 2026 20:26:25 +0000
Message-ID: <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
In-Reply-To: <565040@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040/commits/75040c69546d5545056fdc0d26ce0fc1e396243c
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like golangci-lint, mockery must be compiled with the latest Go it
supports so it can handle projects that use newer toolchains. Building
it against an older Go can cause it to fail on those projects.

Assisted-by: Cursor (Grok 4.6)
---
 pkgs/by-name/go/go-mockery/package.nix   | 7 +++++--
 pkgs/by-name/go/go-mockery_2/package.nix | 8 +++++---
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index f567cf748978..31e205da06e1 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -1,14 +1,17 @@
 {
+  # mockery has historically required changes to support new Go versions, so use the latest
+  # version that mockery supports rather than buildGoLatestModule.
+  # This should be bumped when a mockery release includes support for a new version of Go.
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   go-task,
   gotestsum,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "go-mockery";
   version = "3.8.0";
 
diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
index e5037f3f04c7..9e475253a3c8 100644
--- a/pkgs/by-name/go/go-mockery_2/package.nix
+++ b/pkgs/by-name/go/go-mockery_2/package.nix
@@ -1,14 +1,16 @@
 {
+  # mockery has historically required changes to support new Go versions, so use the latest
+  # version that mockery supports rather than buildGoLatestModule.
+  # This should be bumped when a mockery release includes support for a new version of Go.
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
   go-task,
   gotestsum,
-  getent,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "go-mockery_2";
   # supported upstream until 2029-12-31
   # https://vektra.github.io/mockery/latest/v3/#v2-support-lifecycle
