From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: disbaled MOZ_TELEMETRY_REPORTING
Date: Thu, 06 Aug 2026 00:48:30 +0000
Message-ID: <549708.patch.97b5e2fa6b5b@nixpkgs.nixlore.dev>
In-Reply-To: <549708@nixpkgs.nixlore.dev>
References: <549708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549708/commits/97b5e2fa6b5ba7cda75dd74a5ce5a940b6a462ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01cdb7164ae2079906587d3fbc5adb9c87eb2928)
---
 pkgs/by-name/li/librewolf-unwrapped/librewolf.nix | 4 ++++
 pkgs/by-name/li/librewolf-unwrapped/package.nix   | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
index 1e3bf61a2e63..dca96ea94fb5 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/librewolf.nix
@@ -24,6 +24,10 @@ rec {
     "--enable-lto=thin,cross"
   ];
 
+  extraPreConfigure = ''
+    export MOZ_TELEMETRY_REPORTING=
+  '';
+
   extraPostPatch = ''
     while read patch_name; do
       echo "applying LibreWolf patch: $patch_name"
diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 2dcab94afe52..86076f9126aa 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -20,6 +20,7 @@ in
   branding = "browser/branding/librewolf";
   inherit (librewolf-src)
     extraConfigureFlags
+    extraPreConfigure
     extraPatches
     extraPostPatch
     extraPassthru
