From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aw-server builds
Date: Mon, 12 Oct 2026 00:07:43 +0000
Message-ID: <573019.patch.85183d198982@nixpkgs.nixlore.dev>
In-Reply-To: <573019@nixpkgs.nixlore.dev>
References: <573019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573019/commits/85183d1989829b9345cef6728527884aa08f8d07
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/activitywatch/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index 51751821209c..13f9b8d88ace 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -190,13 +190,14 @@ rec {
 
     src = "${sources}/aw-server-rust";
 
-    cargoHash = "sha256-E89E/LWBPHtb6vX94swodmE+UrWMrzQnm8AO5GeyuoA=";
+    cargoHash = "sha256-x6Qp8nW3EbQbeVPrvV1UQdKMkU83qachrtNOGh30HWw=";
 
     patches = [
-      # Override version string with hardcoded value as it may be outdated upstream.
-      (replaceVars ./override-version.patch {
-        version = sources.rev;
-      })
+      # FIXME
+      # # Override version string with hardcoded value as it may be outdated upstream.
+      # (replaceVars ./override-version.patch {
+      #   version = sources.rev;
+      # })
     ];
 
     nativeBuildInputs = [
@@ -210,6 +211,10 @@ rec {
       rust-jemalloc-sys
     ];
 
+    # FIXME aw-sync features configuration is fscked
+    cargoBuildFlags = [ "--package aw-server" ];
+    cargoTestFlags = [ "--package aw-server" ];
+
     env.AW_WEBUI_DIR = aw-webui;
 
     preCheck = ''
