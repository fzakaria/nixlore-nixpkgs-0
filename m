From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotests: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:01 +0000
Message-ID: <480952.patch.becbc364af52@nixpkgs.nixlore.dev>
In-Reply-To: <480952@nixpkgs.nixlore.dev>
References: <480952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480952/commits/becbc364af52e680c5e010fc2a57d805beb0df7d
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
 pkgs/by-name/go/gotests/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gotests/package.nix b/pkgs/by-name/go/gotests/package.nix
index ba5b7eb53a6c..0b3ac78736c3 100644
--- a/pkgs/by-name/go/gotests/package.nix
+++ b/pkgs/by-name/go/gotests/package.nix
@@ -2,29 +2,41 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gotests";
   version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "cweill";
     repo = "gotests";
-    rev = "v${version}";
-    sha256 = "sha256-lx8gbVm4s4kmm252khoSukrlj5USQS+StGuJ+419QZw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lx8gbVm4s4kmm252khoSukrlj5USQS+StGuJ+419QZw=";
   };
 
   vendorHash = "sha256-/dP8uA1yWBrtmFNHUvcicPhA2qr5R2v1uSwYi+ciypg=";
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   # tests are broken in nix environment
   doCheck = false;
 
+  # gotests doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Generate Go tests from your source code";
     mainProgram = "gotests";
     homepage = "https://github.com/cweill/gotests";
+    changelog = "https://github.com/cweill/gotests/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.asl20;
   };
-}
+})
