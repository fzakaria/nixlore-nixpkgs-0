From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mmctl: don't add an update script
Date: Mon, 24 Nov 2025 19:05:41 +0000
Message-ID: <464656.patch.0d5c8f497403@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/0d5c8f497403e3d20d95939d3b8b5c7d39bfbe96
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mattermost` or `mattermostLatest` update scripts handle this.
---
 pkgs/by-name/mm/mmctl/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmctl/package.nix b/pkgs/by-name/mm/mmctl/package.nix
index 555f8e99f573..eafb9c7fa0ed 100644
--- a/pkgs/by-name/mm/mmctl/package.nix
+++ b/pkgs/by-name/mm/mmctl/package.nix
@@ -1,12 +1,16 @@
 {
+  lib,
   mattermost,
 }:
 
-mattermost.withoutTests.server.overrideAttrs (o: {
+mattermost.withoutTests.server.overrideAttrs (prev: {
   pname = "mmctl";
   subPackages = [ "cmd/mmctl" ];
 
-  meta = o.meta // {
+  # `mattermost` or `mattermostLatest` handle it
+  passthru = lib.removeAttrs prev.passthru [ "updateScript" ];
+
+  meta = prev.meta // {
     description = "Remote CLI tool for Mattermost";
     mainProgram = "mmctl";
   };
