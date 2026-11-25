From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazytrivy: fix build with Go 1.26
Date: Wed, 25 Nov 2026 20:31:35 +0000
Message-ID: <593267.patch.0666df502b5a@nixpkgs.nixlore.dev>
In-Reply-To: <593267@nixpkgs.nixlore.dev>
References: <593267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593267/commits/0666df502b5a95b1ec04dbfcb1b6b843faa06ee8
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/la/lazytrivy/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazytrivy/package.nix b/pkgs/by-name/la/lazytrivy/package.nix
index 2b7def586192..ec726329759e 100644
--- a/pkgs/by-name/la/lazytrivy/package.nix
+++ b/pkgs/by-name/la/lazytrivy/package.nix
@@ -1,13 +1,14 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   makeWrapper,
   trivy,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+# trivy < 0.75 does not build with Go 1.27: https://github.com/aquasecurity/trivy/pull/11127
+buildGo126Module (finalAttrs: {
   pname = "lazytrivy";
   version = "1.4.2";
 
