From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.19.1 -> 0.20.0-dev.2
Date: Mon, 30 Nov 2026 10:13:50 +0000
Message-ID: <595496.patch.509ad425a27e@nixpkgs.nixlore.dev>
In-Reply-To: <595496@nixpkgs.nixlore.dev>
References: <595496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595496/commits/509ad425a27eb18782adaf6d31afd987634c2ff2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/uiua-lang/uiua/blob/refs/tags/0.20.0-dev.2/changelog.md
Diff: https://github.com/uiua-lang/uiua/compare/0.19.1...0.20.0-dev.2
---
 pkgs/by-name/ui/uiua/package.nix  | 7 ++++++-
 pkgs/by-name/ui/uiua/stable.nix   | 1 +
 pkgs/by-name/ui/uiua/unstable.nix | 9 ++++++---
 3 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index fc8ff338207a..03d3930315b6 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -35,7 +35,12 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uiua";
-  inherit (versionInfo) version cargoHash patches;
+  inherit (versionInfo)
+    version
+    cargoHash
+    patches
+    postPatch
+    ;
 
   src = fetchFromGitHub {
     owner = "uiua-lang";
diff --git a/pkgs/by-name/ui/uiua/stable.nix b/pkgs/by-name/ui/uiua/stable.nix
index 3a786061d61f..082e9786fbf0 100644
--- a/pkgs/by-name/ui/uiua/stable.nix
+++ b/pkgs/by-name/ui/uiua/stable.nix
@@ -5,4 +5,5 @@ rec {
   cargoHash = "sha256-eKfqPipGrrKQZLVKyHPYyeGHl8xQEIm4X5I1lfEwdxA=";
   updateScript = ./update-stable.sh;
   patches = [ ./0001-no-network-test.patch ];
+  postPatch = "";
 }
diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 6390413c3f2d..07ad858ce894 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,8 +1,11 @@
 rec {
-  version = "0.19.1";
+  version = "0.20.0-dev.2";
   tag = version;
-  hash = "sha256-wDMOFbwATIp0+wwlGxm5yEqnw7EtNc/savQy3RI2a/8=";
-  cargoHash = "sha256-eKfqPipGrrKQZLVKyHPYyeGHl8xQEIm4X5I1lfEwdxA=";
+  hash = "sha256-BdqS2FG5gPD9C45KVjDGECVKV8VQ20qQgYYd8T3w2Jg=";
+  cargoHash = "sha256-IEQ/GGMtBzWgxalgIGOszybn8Yt96I5CwRjPPo9H0fU=";
   updateScript = ./update-unstable.sh;
   patches = [ ./0001-no-network-test.patch ];
+  postPatch = ''
+    rm tests/fetch.ua
+  '';
 }
