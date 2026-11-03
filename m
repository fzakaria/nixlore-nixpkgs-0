From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dopamine: pin electron to version 43
Date: Tue, 03 Nov 2026 10:38:11 +0000
Message-ID: <582633.patch.a2551e867676@nixpkgs.nixlore.dev>
In-Reply-To: <582633@nixpkgs.nixlore.dev>
References: <582633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582633/commits/a2551e867676010aff3300a7a5611e11f2b34bb6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails with electron 45.
---
 pkgs/by-name/do/dopamine/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 000924591a0f..4d9a4819a83f 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -3,10 +3,13 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  electron,
+  electron_43,
   python3,
   xcodebuild,
 }:
+let
+  electron = electron_43;
+in
 buildNpmPackage (finalAttrs: {
   pname = "dopamine";
   version = "3.0.9";
