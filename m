From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] youtubeuploader: restrict updateScript to v* tags
Date: Mon, 07 Dec 2026 21:51:16 +0000
Message-ID: <598965.patch.b185f3c08c3e@nixpkgs.nixlore.dev>
In-Reply-To: <598965@nixpkgs.nixlore.dev>
References: <598965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598965/commits/b185f3c08c3ec7750ada4742e1d16df226781001
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream still has old calendar-versioned tags (24.04, 23.06, ...) that sort above the current 1.x releases, so nix-update could propose them as newer versions.

Assisted-by: Claude Code
---
 pkgs/by-name/yo/youtubeuploader/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/youtubeuploader/package.nix b/pkgs/by-name/yo/youtubeuploader/package.nix
index 71521ff707b8..37ca4db73baf 100644
--- a/pkgs/by-name/yo/youtubeuploader/package.nix
+++ b/pkgs/by-name/yo/youtubeuploader/package.nix
@@ -19,7 +19,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-wVfJnN9QgF7c2aI3OghfJW9Z6McZ+irgMRSkWvVi1DM=";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # upstream also has old calendar-versioned tags (24.04, 23.06, ...) that sort above 1.x
+    extraArgs = [
+      "--version-regex"
+      "v(.*)"
+    ];
+  };
 
   ldflags = [
     "-s"
