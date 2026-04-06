From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mmctl: don't add an update script
Date: Mon, 06 Apr 2026 02:08:38 +0000
Message-ID: <507143.patch.98a974ecb0bf@nixpkgs.nixlore.dev>
In-Reply-To: <507143@nixpkgs.nixlore.dev>
References: <507143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507143/commits/98a974ecb0bf146e065e4098c30ec8c9e7b56f3a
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
