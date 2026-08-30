From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] stats: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:47 +0000
Message-ID: <557896.patch.08ca3e01479d@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/08ca3e01479dcb3baeaa3a8e0c9a21642926604a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/st/stats/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index d951e6aff0e2..3636545894e5 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
-  swiftPackages,
   fetchFromGitHub,
   leveldb,
   perl,
+  stdenv,
+  swift,
   actool,
   makeWrapper,
   rcodesign,
@@ -11,8 +12,6 @@
 }:
 
 let
-  inherit (swiftPackages) stdenv swift;
-
   frameworks = [
     "Kit"
     "CPU"
