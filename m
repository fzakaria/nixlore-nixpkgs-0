From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] fleet-orbit: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:03 +0000
Message-ID: <568021.patch.a3d2de05a948@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/a3d2de05a948675c092881e42d997254c6c6c51f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet-orbit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
index ac56a97c4d34..a655ea0a218c 100644
--- a/pkgs/by-name/fl/fleet-orbit/package.nix
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -55,12 +55,12 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/fleetdm/fleet/releases/tag/orbit-v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
-      {
+      (lib.licenses.mkLicense {
         shortName = "fleet-ee";
         fullName = "Fleet Enterprise Edition License";
         url = "https://github.com/fleetdm/fleet/blob/orbit-v${finalAttrs.version}/ee/LICENSE";
         free = false;
-      }
+      })
     ];
     mainProgram = "orbit";
     maintainers = with lib.maintainers; [
