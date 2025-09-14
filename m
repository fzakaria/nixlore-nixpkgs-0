From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tmdbsimple: Assigned a more relevant updater
Date: Sun, 14 Sep 2025 13:52:58 +0000
Message-ID: <442911.patch.20730b8576c0@nixpkgs.nixlore.dev>
In-Reply-To: <442911@nixpkgs.nixlore.dev>
References: <442911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442911/commits/20730b8576c0d0c29bf4e8079ce214a3f1e5ec61
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tmdbsimple/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tmdbsimple/default.nix b/pkgs/development/python-modules/tmdbsimple/default.nix
index d629e66ac1ce..97fd4e3a9982 100644
--- a/pkgs/development/python-modules/tmdbsimple/default.nix
+++ b/pkgs/development/python-modules/tmdbsimple/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   requests,
+  unstableGitUpdater,
 }:
 
 buildPythonPackage {
@@ -27,6 +28,8 @@ buildPythonPackage {
   # The tests require an internet connection and an API key
   doCheck = false;
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Wrapper for The Movie Database API v3";
     homepage = "https://github.com/celiao/tmdbsimple";
