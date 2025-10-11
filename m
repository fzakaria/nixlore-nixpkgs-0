From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onesixtyone: 0-unstable-2019-12-26 -> 0.3.4-unstable-2025-08-30
Date: Sat, 11 Oct 2025 16:39:13 +0000
Message-ID: <451051.patch.cf626af722e3@nixpkgs.nixlore.dev>
In-Reply-To: <451051@nixpkgs.nixlore.dev>
References: <451051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451051/commits/cf626af722e3962ac732903fed2de7970e8931a6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - add and test unstableGitUpdater to track latest release
---
 pkgs/by-name/on/onesixtyone/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onesixtyone/package.nix b/pkgs/by-name/on/onesixtyone/package.nix
index 6584f6affb9c..3bc04f474f02 100644
--- a/pkgs/by-name/on/onesixtyone/package.nix
+++ b/pkgs/by-name/on/onesixtyone/package.nix
@@ -2,17 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "onesixtyone";
-  version = "unstable-2019-12-26";
+  version = "0.3.4-unstable-2025-08-30";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "onesixtyone";
-    rev = "9ce1dcdad73d45c8694086a4f90d7713be1cbdd7";
-    sha256 = "111nxn4pcbx6p9j8cjjxv1j1s7dgf7f4dix8acsmahwbpzinzkg3";
+    rev = "3bedd7cab7fe1bcfc2def208f87fbf10a013efc7";
+    hash = "sha256-9gvulDEaEFZdGl/x5oNHTuMNbBK56dgOydQRyzGO29Q=";
   };
 
   buildPhase = ''
@@ -23,6 +24,12 @@ stdenv.mkDerivation {
     install -D onesixtyone $out/bin/onesixtyone
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/trailofbits/onesixtyone";
+    tagPrefix = "v";
+    branch = "master"; # optional, defaults to default branch
+  };
+
   meta = with lib; {
     description = "Fast SNMP Scanner";
     homepage = "https://github.com/trailofbits/onesixtyone";
