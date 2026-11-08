From: "David Thievon" <david.thievon@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config-store: 1.0.0 -> 1.0.1
Date: Sun, 08 Nov 2026 19:35:49 +0000
Message-ID: <585070.patch.36ede5f2b76f@nixpkgs.nixlore.dev>
In-Reply-To: <585070@nixpkgs.nixlore.dev>
References: <585070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585070/commits/36ede5f2b76f17e984d6bf061af022fc7c5bb3a0
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/config-store/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
index 5451aca532ae..cfd79810bf40 100644
--- a/pkgs/by-name/co/config-store/package.nix
+++ b/pkgs/by-name/co/config-store/package.nix
@@ -2,19 +2,24 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "config-store";
-  version = "1.0.0";
+  version = "1.0.1";
+
+  buildInputs = [
+    sqlite
+  ];
 
   src = fetchFromGitHub {
     owner = "DOD-101";
     repo = "config-store";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dmFIB9tVI5/hnI+VKeawFzKi6UJrRis0tpeQE5a5dGU=";
+    hash = "sha256-6axlKQdg0DRe6bAPRO+TOW1tAZ2lXYVKwJG68hEZZMI=";
   };
 
-  cargoHash = "sha256-3KguaKy+4t7txqKEoWhIMvAjtRgVgO7vEGfVlxJp3Ts=";
+  cargoHash = "sha256-cj71M3JLxrrKCBoHuoVvpNL59ZlWh5NCDQaJnZ3xhUA=";
 
   meta = {
     description = "Simple key-value store designed to be used from shell scripts written in Rust";
