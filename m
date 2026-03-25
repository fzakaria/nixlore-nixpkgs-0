From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: patch CVE-2026-32810 and CVE-2026-32733
Date: Wed, 25 Mar 2026 06:29:05 +0000
Message-ID: <503267.patch.601e61202f60@nixpkgs.nixlore.dev>
In-Reply-To: <503267@nixpkgs.nixlore.dev>
References: <503267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503267/commits/601e61202f60212a60ada4fad7674a346813d063
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unable to backport 2026.5 update due to newer
rustc version required
---
 pkgs/by-name/ha/halloy/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 074d88c7e8f4..ca3d3d8feedf 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -14,6 +14,7 @@
   wayland,
   xorg,
   alsa-lib,
+  fetchpatch2,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,6 +30,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-lxRLTVtc2Gu3x3bt4po4q5/sfmRXb7CslEQIP8hX0+Q=";
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-32733.patch";
+      url = "https://github.com/squidowl/halloy/commit/0f77b2cfc5f822517a256ea5a4b94bad8bfe38b6.patch?full_index=1";
+      hash = "sha256-hi3idb7obz7cGDzG9hdNMOjolGsEEZhjgc6T61Gee+Q=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2026-32810.patch";
+      url = "https://github.com/squidowl/halloy/commit/f180e41061db393acf65bc99f5c5e7397586d9cb.patch?full_index=1";
+      hash = "sha256-1S+xSwx/PANs8HSzQvXTAmzFJkZCw5BRUEttcl5v0pM=";
+    })
+  ];
+
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
