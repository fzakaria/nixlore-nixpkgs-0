From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] river-channel: use fetchFromCodeberg instead of fetchFromGitea
Date: Sun, 08 Nov 2026 15:35:33 +0000
Message-ID: <584978.patch.a4887ff6f3c9@nixpkgs.nixlore.dev>
In-Reply-To: <584978@nixpkgs.nixlore.dev>
References: <584978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584978/commits/a4887ff6f3c921fa0a454cd27c27a896e05e3f0c
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 1ad3cb6eb6af..1cd897ccfec1 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   zig,
   pkg-config,
   wayland-scanner,
@@ -18,8 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
