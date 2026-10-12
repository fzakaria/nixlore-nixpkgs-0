From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aravis: configure updateScript for stable releases
Date: Mon, 12 Oct 2026 21:32:22 +0000
Message-ID: <573386.patch.75ed36f236ba@nixpkgs.nixlore.dev>
In-Reply-To: <573386@nixpkgs.nixlore.dev>
References: <573386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573386/commits/75ed36f236baa368b07faf361e7ab71045dfb889
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent the update bot from bumping to 0.9.x releases, which are
currently marked as pre-release. They get the prefered choice by the bot
once they become stable.
---
 pkgs/by-name/ar/aravis/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index bf99f9f5ea33..189246502cf2 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -21,6 +21,8 @@
 
   enablePacketSocket ? true,
   enableFastHeartbeat ? false,
+
+  nix-update-script,
 }:
 
 assert enableGstPlugin -> gst_all_1 != null;
@@ -84,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
   # needed for fakegv tests
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
   meta = {
     description = "Library for video acquisition using GenICam cameras";
     longDescription = ''
