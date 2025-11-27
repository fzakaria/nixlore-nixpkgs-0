From: "Narendra S" <narendra.s1232@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dell-bios-fancontrol: Make requested changes
Date: Thu, 27 Nov 2025 23:22:06 +0000
Message-ID: <465772.patch.7324322b6f0a@nixpkgs.nixlore.dev>
In-Reply-To: <465772@nixpkgs.nixlore.dev>
References: <465772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465772/commits/7324322b6f0ab5d0a5a3ce37c628b604fb097011
X-GitHub-Login: TotalyEnglizLitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `fetchFromGitHub` instead of `fetchgit`
- Modify version to adhere to convention
- remove buildPhase as it calls make by default
---
 pkgs/by-name/de/dell-bios-fan-control/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
index 38a1917f3fe3..d8b35b1dba9e 100644
--- a/pkgs/by-name/de/dell-bios-fan-control/package.nix
+++ b/pkgs/by-name/de/dell-bios-fan-control/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dell-bios-fan-control";
-  version = "20220119"; # upstream does not use versioning - use date of last commit
+  version = "0-unstable-2022-01-19";
 
-  src = fetchgit {
-    url = "https://github.com/TomFreudenberg/dell-bios-fan-control.git";
+  src = fetchFromGitHub {
+    owner = "TomFreudenberg";
+    repo = "dell-bios-fan-control";
     rev = "27006106595bccd6c309da4d1499f93d38903f9a";
     hash = "sha256-3ihzvwL86c9VJDfGpbWpkOwZ7qU0E5U2UuOeCwPMR1s=";
   };
 
-  buildPhase = ''make'';
   installPhase = ''
     mkdir -p $out/bin
     cp dell-bios-fan-control $out/bin
