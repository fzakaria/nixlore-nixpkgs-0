From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runapp: unpin gcc15Stdenv
Date: Thu, 13 Aug 2026 13:13:28 +0000
Message-ID: <552293.patch.22491db39ca4@nixpkgs.nixlore.dev>
In-Reply-To: <552293@nixpkgs.nixlore.dev>
References: <552293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552293/commits/22491db39ca42ee14015c516a17d7153bef5691a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runapp pinned this in order to get features that were not in gcc 14,
the default at the time: https://github.com/NixOS/nixpkgs/pull/447721#discussion_r2394453800.
now, gcc 15 is the default and this will prevent runapp from
automatically being able to leverage features and improvements from gcc
16 and newer as we update, so lets drop the pin given it's no longer
necessary.
---
 pkgs/by-name/ru/runapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runapp/package.nix b/pkgs/by-name/ru/runapp/package.nix
index 908b436ba1d8..6e6d9b1dbc02 100644
--- a/pkgs/by-name/ru/runapp/package.nix
+++ b/pkgs/by-name/ru/runapp/package.nix
@@ -1,12 +1,12 @@
 {
   fetchFromGitHub,
-  gcc15Stdenv,
+  stdenv,
   lib,
   nix-update-script,
   pkg-config,
   systemd,
 }:
-gcc15Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "runapp";
   version = "0.5.1";
 
