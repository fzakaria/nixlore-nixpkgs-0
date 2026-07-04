From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] plane: add DannyDannyDanny as maintainer
Date: Sat, 04 Jul 2026 13:21:23 +0000
Message-ID: <538373.patch.f0c785a37016@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/f0c785a37016e11c70c561c86c2812a42e56691b
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lists a maintainer for both the package and the NixOS module, matching
the usual expectation for a new stateful service. Adds the
maintainer-list.nix entry (no prior entry existed for this GitHub
account).
---
 maintainers/maintainer-list.nix           | 6 ++++++
 nixos/modules/services/web-apps/plane.nix | 2 ++
 pkgs/by-name/pl/plane/package.nix         | 2 +-
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 64b1e118221e..884c26d9bcb7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6587,6 +6587,12 @@
     name = "Dan Nixon";
     matrix = "@dannixon:matrix.org";
   };
+  DannyDannyDanny = {
+    email = "dth@taiga.ai";
+    github = "DannyDannyDanny";
+    githubId = 16453674;
+    name = "Daniel Thoren";
+  };
   dansbandit = {
     github = "dansbandit";
     githubId = 4530687;
diff --git a/nixos/modules/services/web-apps/plane.nix b/nixos/modules/services/web-apps/plane.nix
index 66448c568378..1b0395ba4341 100644
--- a/nixos/modules/services/web-apps/plane.nix
+++ b/nixos/modules/services/web-apps/plane.nix
@@ -21,6 +21,8 @@ let
   envToString = env: lib.concatStringsSep "\n" (lib.mapAttrsToList (k: v: "${k}=${v}") env);
 in
 {
+  meta.maintainers = with lib.maintainers; [ DannyDannyDanny ];
+
   options.services.plane = {
     enable = lib.mkEnableOption "Plane project management server";
 
diff --git a/pkgs/by-name/pl/plane/package.nix b/pkgs/by-name/pl/plane/package.nix
index 2e4a76767abe..c3c4a714631b 100644
--- a/pkgs/by-name/pl/plane/package.nix
+++ b/pkgs/by-name/pl/plane/package.nix
@@ -240,7 +240,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://plane.so";
     changelog = "https://github.com/makeplane/plane/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ DannyDannyDanny ];
     platforms = lib.platforms.linux;
     mainProgram = "plane-api";
   };
