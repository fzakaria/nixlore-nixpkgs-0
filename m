From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libopenshot: add changelog and update script
Date: Wed, 11 Nov 2026 14:34:50 +0000
Message-ID: <586749.patch.2b599dc74a0e@nixpkgs.nixlore.dev>
In-Reply-To: <586749@nixpkgs.nixlore.dev>
References: <586749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586749/commits/2b599dc74a0e462b0020bb317e9163421692816f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to the upstream releases page and add an update script, since the package follows upstream's default branch.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/li/libopenshot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
index 3e67fe91780e..c35c3af5f24a 100644
--- a/pkgs/by-name/li/libopenshot/package.nix
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -15,6 +15,7 @@
   jsoncpp,
   libopenshot-audio,
   llvmPackages,
+  nix-update-script,
   opencv4,
   pipewire,
   pkg-config,
@@ -105,10 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit libopenshot-audio;
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
   meta = {
     homepage = "http://openshot.org/";
+    changelog = "https://github.com/OpenShot/libopenshot/releases";
     description = "Free, open-source video editor library";
     longDescription = ''
       OpenShot Library (libopenshot) is an open-source project dedicated to
