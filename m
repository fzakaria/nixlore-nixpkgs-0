From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] podman-tui: 1.8.1 -> 1.9.0
Date: Mon, 06 Oct 2025 17:54:02 +0000
Message-ID: <449209.patch.83977c632795@nixpkgs.nixlore.dev>
In-Reply-To: <449209@nixpkgs.nixlore.dev>
References: <449209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449209/commits/83977c6327955be474628d59f98a08f21d493c48
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-tui/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
index 73ddb2e0a951..e69336dcd2b7 100644
--- a/pkgs/by-name/po/podman-tui/package.nix
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -4,17 +4,18 @@
   fetchFromGitHub,
   buildGoModule,
   testers,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "podman-tui";
-  version = "1.8.1";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lvqitz4H10ILg2b6Mlw1DoWoByFKJaDiCo5zTlzTBQ4=";
+    hash = "sha256-vE2GG7lDGORTuziNSoKJWNKGhskcGuEh6U2KHrGu0JQ=";
   };
 
   vendorHash = null;
@@ -48,6 +49,8 @@ buildGoModule (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/containers/podman-tui";
     description = "Podman Terminal UI";
