From: "System administrator" <root@jonquille.jonquille>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] jmc2obj: add updatescript
Date: Thu, 12 Mar 2026 15:59:47 +0000
Message-ID: <499297.patch.73d44b2631dd@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297/commits/73d44b2631ddf50ef031caeac5548b8b6e822528
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmc2obj/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index b4abf1aff21c..f9d5aeaddee1 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -4,6 +4,7 @@
   jre,
   makeWrapper,
   maven,
+  nix-update-script,
 }:
 
 maven.buildMavenPackage rec {
@@ -33,6 +34,8 @@ maven.buildMavenPackage rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/jmc2obj/j-mc-2-obj/releases/tag/${version}";
     description = "Java-based Minecraft-to-OBJ exporter";
