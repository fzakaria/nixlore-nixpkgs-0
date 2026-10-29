From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uptime-kuma: inherit nodejs and use tag on changelog url
Date: Thu, 29 Oct 2026 00:46:25 +0000
Message-ID: <580320.patch.46c14af3e4c4@nixpkgs.nixlore.dev>
In-Reply-To: <580320@nixpkgs.nixlore.dev>
References: <580320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580320/commits/46c14af3e4c42201853dfb2b4393dcb4ef2bb62c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inheriting nodejs allows for easier overriding.
---
 pkgs/by-name/up/uptime-kuma/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index e3b114b2e05a..44d98c9555e5 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -22,6 +22,7 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-DvvewtonV+0fuv1OgmnPt4Pihw26GVaRBWBMQmkieNI=";
   };
 
+  inherit nodejs;
   npmDepsHash = "sha256-BlfgcvScmHV4weoviotGKB3tCa8mFBeoHYU+OPE/A/Q=";
 
   patches = [
@@ -59,7 +60,7 @@ buildNpmPackage (finalAttrs: {
     description = "Fancy self-hosted monitoring tool";
     mainProgram = "uptime-kuma-server";
     homepage = "https://github.com/louislam/uptime-kuma";
-    changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       julienmalka
