From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.nixos: pass through `lib`
Date: Sat, 01 Nov 2025 10:27:40 +0000
Message-ID: <457506.patch.1c356e2fa5a3@nixpkgs.nixlore.dev>
In-Reply-To: <457506@nixpkgs.nixlore.dev>
References: <457506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457506/commits/1c356e2fa5a3a8b2d68ac4d1ebf8ef67c818d7b7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval-config.nix re-imports lib/default.nix if it isn't passed an
instance which can bypass user defined extensions to lib. This is
confusing when overlaying nixpkgs with a modified lib and using
pkgs.nixos.

There are likely more instances of this sort of problem since things are
kind of happy to reimport lib, but I haven't spotted anything that seems
as serious. Most of those instances are jobset definitions and
maintainer scripts which should be fine to assume a vanilla lib.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc8144c1cfcb..41f5cf4089e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14152,6 +14152,7 @@ with pkgs;
     configuration:
     let
       c = import (path + "/nixos/lib/eval-config.nix") {
+        inherit lib;
         modules = [
           (
             { lib, ... }:
