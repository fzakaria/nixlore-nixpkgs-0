From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisparr_3: fix build on darwin
Date: Fri, 13 Nov 2026 08:42:28 +0000
Message-ID: <587559.patch.e90caf0e6d10@nixpkgs.nixlore.dev>
In-Reply-To: <587559@nixpkgs.nixlore.dev>
References: <587559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587559/commits/e90caf0e6d102f83aca874c69e83ddf73f8813cb
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index f76bc081af72..fa27d9012a07 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -2,6 +2,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
+  fetchpatch2,
   fetchYarnDeps,
   lib,
   nix-update-script,
@@ -28,6 +29,19 @@ buildDotnetModule (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  patches = [
+    # https://github.com/Whisparr/Whisparr-Eros/pull/1039
+    (fetchpatch2 {
+      name = "remove-trakt-connection.patch";
+      url = "https://github.com/Whisparr/Whisparr-Eros/commit/3881db749d6edbd14599eabab34c4dd2c594df77.patch?full_index=1";
+      includes = [
+        "src/NzbDrone.Core.Test/NotificationTests/TraktTests/*"
+        "src/NzbDrone.Core/Notifications/Trakt/*"
+      ];
+      hash = "sha256-IulnlR6zS+22d6g7yVaFv5Y4GhprOSSC9oUe3eicmPg=";
+    })
+  ];
+
   postPatch = "mv src/NuGet.config NuGet.Config";
 
   installPath = "${placeholder "out"}/lib/whisparr/bin";
