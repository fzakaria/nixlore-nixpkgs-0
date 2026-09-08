From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] godot3: add updateScript
Date: Tue, 08 Sep 2026 19:40:44 +0000
Message-ID: <561397.patch.18dc58fcce63@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/18dc58fcce632515fc07a1b3b82bd0793b7a362b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba6dfda54cd7cae81b003fc3c6d4403b9474f2eb)
---
 pkgs/development/tools/godot/3/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 4e5fdcc04a2d..7928cb6ee011 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -18,6 +18,7 @@
   libxrandr,
   libxrender,
   makeWrapper,
+  nix-update-script,
   openssl,
   pkg-config,
   scons,
@@ -170,6 +171,13 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "(3\\..*)-stable"
+    ];
+  };
+
   meta = {
     homepage = "https://godotengine.org";
     description =
