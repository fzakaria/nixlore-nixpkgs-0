From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: unpin gcc15Stdenv
Date: Thu, 13 Aug 2026 13:10:35 +0000
Message-ID: <552291.patch.5ccfed4b2d45@nixpkgs.nixlore.dev>
In-Reply-To: <552291@nixpkgs.nixlore.dev>
References: <552291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552291/commits/5ccfed4b2d450895d9982ce4ba924e6c3554ef7d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libresplit pinned this in order to get features that were not in gcc 14,
the default at the time: https://github.com/NixOS/nixpkgs/pull/454352#discussion_r2527094601.
now, gcc 15 is the default and this will prevent libresplit from
automatically being able to leverage features from gcc 16 and newer as
we update, so lets drop the pin given it's no longer necessary.
---
 pkgs/by-name/li/libresplit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 1d987f13a68c..adc7c021c474 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  gcc15Stdenv,
+  stdenv,
   fetchFromGitHub,
   gtk3,
   jansson,
@@ -12,7 +12,7 @@
   wrapGAppsHook3,
 }:
 
-gcc15Stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "libresplit";
   version = "0-unstable-2026-02-11";
 
