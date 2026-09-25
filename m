From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smartgit: add aarch64-linux support
Date: Fri, 25 Sep 2026 22:25:35 +0000
Message-ID: <566988.patch.722d104286e4@nixpkgs.nixlore.dev>
In-Reply-To: <566988@nixpkgs.nixlore.dev>
References: <566988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566988/commits/722d104286e4c0360bbd1769ec4accc4a0def1b8
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The no-git Linux tarball already ships org.eclipse.swt.gtk.linux.aarch64.jar
alongside the x86_64 one, JNA bundles native libraries for all
architectures, and the bundled x86_64 JRE is not used since the package
runs on openjdk21 from nixpkgs.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sm/smartgit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 37d393e04754..396bedef9b77 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -109,7 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://www.smartgit.dev/changelogs/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
     license = lib.licenses.unfree;
     mainProgram = "smartgit";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     maintainers = with lib.maintainers; [
       jraygauthier
       tmssngr
