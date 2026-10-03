From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cline: fix update script
Date: Sat, 03 Oct 2026 11:14:09 +0000
Message-ID: <569757.patch.e14898252c4b@nixpkgs.nixlore.dev>
In-Reply-To: <569757@nixpkgs.nixlore.dev>
References: <569757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569757/commits/e14898252c4bf4c5563eb15d40957e23d554bf76
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
index 6f46335e4b0b..b679da9376d8 100644
--- a/pkgs/by-name/cl/cline/package.nix
+++ b/pkgs/by-name/cl/cline/package.nix
@@ -173,9 +173,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
-      # CLI releases are tagged with `cli-v` prefix, e.g. `cli-v1.2.3`
+      # CLI releases are tagged with `cli-v` prefix, e.g. `cli-v1.2.3`.
       "--version-regex"
-      "^cli-v"
+      "^cli-v(.*)"
       # Recompute FOD hash of the node_modules derivation as well
       "--subpackage"
       "node_modules"
