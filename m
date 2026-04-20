From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mmctl: allow overrides
Date: Mon, 20 Apr 2026 00:38:53 +0000
Message-ID: <511608.patch.47b55a036c35@nixpkgs.nixlore.dev>
In-Reply-To: <511608@nixpkgs.nixlore.dev>
References: <511608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511608/commits/47b55a036c35379debd59c9a9e05c4ca6f28eaa5
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1657ef4f29576148fd2ba0c77e765a9832a6413)
---
 pkgs/by-name/mm/mmctl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmctl/package.nix b/pkgs/by-name/mm/mmctl/package.nix
index eafb9c7fa0ed..a15df91be1af 100644
--- a/pkgs/by-name/mm/mmctl/package.nix
+++ b/pkgs/by-name/mm/mmctl/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   mattermost,
-}:
+  ...
+}@args:
 
-mattermost.withoutTests.server.overrideAttrs (prev: {
+(mattermost.override args).withoutTests.server.overrideAttrs (prev: {
   pname = "mmctl";
   subPackages = [ "cmd/mmctl" ];
 
