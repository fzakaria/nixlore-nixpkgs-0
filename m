From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/82] mir_2_15: mark as broken
Date: Fri, 28 Aug 2026 17:11:02 +0000
Message-ID: <557451.patch.2036e92086bb@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/2036e92086bb90fdc15c271ae3cb4f2b128c2025
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's deeply questionable that this exists in the first place, this
release is three years old now.

For the sake of not ripping out a full desktop environment[1], I'm leaving
it in for now.

Failing Hydra build: https://hydra.nixos.org/build/344169110

[1] Lomiri and the build fails with `pkgs.mir`
---
 pkgs/servers/mir/common.nix  | 2 ++
 pkgs/servers/mir/default.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 28a2d5f566bf..8693a3027011 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -53,6 +53,7 @@
 {
   version,
   pinned ? false,
+  broken ? false,
   hash,
   cargoHash ? null,
   patches ? [ ],
@@ -298,6 +299,7 @@ stdenv.mkDerivation (
     };
 
     meta = {
+      inherit broken;
       description = "Display server and Wayland compositor developed by Canonical";
       homepage = "https://mir-server.io";
       changelog = "https://github.com/canonical/mir/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 873dca525581..e3044d42d221 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -11,6 +11,7 @@ in
   };
 
   mir_2_15 = common {
+    broken = true; # doesn't build with glibc 2.44
     version = "2.15.0";
     pinned = true;
     hash = "sha256-c1+gxzLEtNCjR/mx76O5QElQ8+AO4WsfcG7Wy1+nC6E=";
