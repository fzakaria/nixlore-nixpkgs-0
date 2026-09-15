From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] octoprint.plugins.prusaslicerthumbnails: fix missing imghdr dependency
Date: Tue, 15 Sep 2026 04:05:44 +0000
Message-ID: <563428.patch.fd0ec88e318d@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/fd0ec88e318dd2f17edd86cc37cd90b9512b2f62
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imports imghdr, part of the Python standard library removed in Python
3.13 (PEP 594), so the plugin fails to load entirely:

  ModuleNotFoundError: No module named 'imghdr'

Still present in upstream's latest release (1.2.3), so a version bump
alone wouldn't fix it. Add standard-imghdr, nixpkgs' backport of the
removed module, already used by several other packages (e.g. autokey,
inventree, tandoor-recipes).

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 7ea207136b6f..2f4a2bac16b3 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -455,7 +455,12 @@ in
       sha256 = "sha256-5TUx64i3VIUXtpIf4mo3hP//kXE+LuuLaZEJYgv4hVs=";
     };
 
-    propagatedBuildInputs = with super; [ psutil ];
+    # Plugin imports `imghdr`, part of the standard library removed in
+    # Python 3.13 (PEP 594). Add nixpkgs' backport of it.
+    propagatedBuildInputs = with super; [
+      psutil
+      standard-imghdr
+    ];
 
     meta = {
       description = "Plugin that extracts thumbnails from uploaded gcode files sliced by PrusaSlicer";
