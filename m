From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomodifytags: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:06 +0000
Message-ID: <480954.patch.1640f1fdf8a7@nixpkgs.nixlore.dev>
In-Reply-To: <480954@nixpkgs.nixlore.dev>
References: <480954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480954/commits/1640f1fdf8a74e2600425de8544f42a0feaeee45
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern instead of rec
- Replace rev with tag for GitHub releases
- Replace sha256 with hash
- Add ldflags for binary stripping
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/go/gomodifytags/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gomodifytags/package.nix b/pkgs/by-name/go/gomodifytags/package.nix
index 567499f9e6d3..2d92dfb96729 100644
--- a/pkgs/by-name/go/gomodifytags/package.nix
+++ b/pkgs/by-name/go/gomodifytags/package.nix
@@ -2,26 +2,38 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gomodifytags";
   version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "fatih";
     repo = "gomodifytags";
-    rev = "v${version}";
-    sha256 = "sha256-XVjSRW7FzXbGmGT+xH4tNg9PVXvgmhQXTIrYYZ346/M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XVjSRW7FzXbGmGT+xH4tNg9PVXvgmhQXTIrYYZ346/M=";
   };
 
   vendorHash = "sha256-0eWrkOcaow+W2Daaw2rzugfS+jqhN6RE2iCdpui9aQg=";
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # gomodifytags doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Go tool to modify struct field tags";
     mainProgram = "gomodifytags";
     homepage = "https://github.com/fatih/gomodifytags";
+    changelog = "https://github.com/fatih/gomodifytags/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.bsd3;
   };
-}
+})
