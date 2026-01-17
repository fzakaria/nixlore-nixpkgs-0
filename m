From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopkgs: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:04 +0000
Message-ID: <480953.patch.eaaeeca451a0@nixpkgs.nixlore.dev>
In-Reply-To: <480953@nixpkgs.nixlore.dev>
References: <480953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480953/commits/eaaeeca451a020571dc8b42b80c54a169ef6ddfd
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern instead of rec
- Replace rev with tag for GitHub releases
- Add ldflags for binary stripping
- Add nix-update-script for easier updates
- Add changelog URL to meta
---
 pkgs/by-name/go/gopkgs/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopkgs/package.nix b/pkgs/by-name/go/gopkgs/package.nix
index f4b8c3a86cb2..b9ad58132e11 100644
--- a/pkgs/by-name/go/gopkgs/package.nix
+++ b/pkgs/by-name/go/gopkgs/package.nix
@@ -2,16 +2,17 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gopkgs";
   version = "2.1.2";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "uudashr";
     repo = "gopkgs";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ll5fhwzzCNL0UtMLNSGOY6Yyy0EqI8OZ1iqWad4KU8k=";
   };
 
@@ -19,13 +20,24 @@ buildGoModule rec {
 
   subPackages = [ "cmd/gopkgs" ];
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   doCheck = false;
 
+  # gopkgs doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool to get list available Go packages";
     mainProgram = "gopkgs";
     homepage = "https://github.com/uudashr/gopkgs";
+    changelog = "https://github.com/uudashr/gopkgs/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.mit;
   };
-}
+})
