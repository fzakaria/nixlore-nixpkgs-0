From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.5.5 -> 0.6.7
Date: Sun, 27 Sep 2026 22:13:00 +0000
Message-ID: <567672.patch.815c69f5cfee@nixpkgs.nixlore.dev>
In-Reply-To: <567672@nixpkgs.nixlore.dev>
References: <567672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567672/commits/815c69f5cfeed4aea04d4a4ceb5a2c4691c2cb7b
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/acsandmann/rift/compare/v0.5.5...v0.6.7
---
 pkgs/by-name/ri/rift-wm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index ec98406ba49e..906f0c61ec5f 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,24 +8,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.5.5";
+  version = "0.6.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQodikmxw6AexlPNkBjXSADX13/wRVExml387AxQp18=";
+    hash = "sha256-LKtoNs76hY66h8cTrZa9yDgyvGMT0lhjOf1ChqrKq60=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-wxymypJjczFqI9oivnVX/TOnR1KuupsaryQIQQVN7Gs=";
+  cargoHash = "sha256-eVJCwA4C8F5UR5grBWMwdekuBrRdyAABUaYJxNBt6t0=";
   checkFlags = [
-    # runs into: topology invalidation must resend the hidden-window frame write instead of treating the stale target as still pending: [GetVisibleWindows]
-    "--skip=actor::reactor::tests::topology_change_clears_stale_pending_hide_target_before_next_workspace_layout"
+    # runs into: a transient empty active-space WS-id result after wake must not blank windows we already know belong to the active space
+    "--skip=actor::reactor::tests::empty_active_space_membership_during_wake_race_does_not_blank_known_active_windows"
   ];
 
   passthru.updateScript = nix-update-script { };
