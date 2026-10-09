From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainers/upgradeGroups/stardust-xr: init; stardust-xr-*: set meta.upgradeGroup
Date: Fri, 09 Oct 2026 16:57:03 +0000
Message-ID: <572185.patch.506f4b71b172@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185/commits/506f4b71b172be6c3d998b7a61d357c6069a38ec
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/upgrade-groups.nix                            | 8 ++++++++
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix        | 1 +
 pkgs/by-name/st/stardust-xr-flatland/package.nix          | 1 +
 pkgs/by-name/st/stardust-xr-gravity/package.nix           | 1 +
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 1 +
 pkgs/by-name/st/stardust-xr-protostar/package.nix         | 1 +
 pkgs/by-name/st/stardust-xr-server/package.nix            | 1 +
 7 files changed, 14 insertions(+)

diff --git a/maintainers/upgrade-groups.nix b/maintainers/upgrade-groups.nix
index e1e6b0a16c19..36557ae7809f 100644
--- a/maintainers/upgrade-groups.nix
+++ b/maintainers/upgrade-groups.nix
@@ -38,5 +38,13 @@ lib.mapAttrs (name: value: value // { inherit name; }) {
       teams = with lib.teams; [ cosmic ];
     };
   };
+  stardust-xr = {
+    prTitle =
+      oldPkgs: newPkgs:
+      "stardust-xr-*: ${oldPkgs.stardust-xr-server.version} -> ${newPkgs.stardust-xr-server.version}";
+    meta = {
+      teams = with lib.teams; [ stardust-xr ];
+    };
+  };
   # keep-sorted end
 }
diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index c6ea17830f86..f6a88a4d22d7 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "atmosphere";
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index a9061a2dc8a5..b299d047e3d2 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "flatland";
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d0874a8b1de4..928e3875c8f0 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "gravity";
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index 57e9ba4b5409..db83d98dd19d 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index f63297e780db..1dc66dd627cc 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -48,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 9490b012cc30..e4bd7c58c773 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "stardust-xr-server";
     teams = with lib.teams; [ stardust-xr ];
+    upgradeGroup = lib.upgradeGroups.stardust-xr;
     platforms = lib.platforms.unix;
   };
 })
