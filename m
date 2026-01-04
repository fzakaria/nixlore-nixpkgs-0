From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: pin nodejs version to nodejs_22
Date: Sun, 04 Jan 2026 06:17:01 +0000
Message-ID: <476786.patch.413af61a0a10@nixpkgs.nixlore.dev>
In-Reply-To: <476786@nixpkgs.nixlore.dev>
References: <476786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476786/commits/413af61a0a1052968265df26b56c0936737797a2
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to nodejs_24 was causing npm ci to fail on this package.
This patch pins the node version to 22.
---
 pkgs/by-name/su/super-productivity/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 36849cc31709..7195efe492ff 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -10,14 +10,18 @@
   prefetch-npm-deps,
   rsync,
   stdenv,
+  nodejs_22,
 }:
 let
   electron = electron_37;
+  nodejs = nodejs_22;
 in
 buildNpmPackage rec {
   pname = "super-productivity";
   version = "16.7.3";
 
+  inherit nodejs;
+
   src = fetchFromGitHub {
     owner = "johannesjo";
     repo = "super-productivity";
