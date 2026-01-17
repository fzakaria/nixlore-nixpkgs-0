From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: adopt modern best practices
Date: Sat, 17 Jan 2026 08:40:14 +0000
Message-ID: <480957.patch.8666cfb782ef@nixpkgs.nixlore.dev>
In-Reply-To: <480957@nixpkgs.nixlore.dev>
References: <480957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480957/commits/8666cfb782ef26b64b39c5e8f28485741b0ce47b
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
 pkgs/by-name/de/delve/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delve/package.nix b/pkgs/by-name/de/delve/package.nix
index eb3d48f4bb6a..56264a50fdaa 100644
--- a/pkgs/by-name/de/delve/package.nix
+++ b/pkgs/by-name/de/delve/package.nix
@@ -3,16 +3,17 @@
   buildGoModule,
   fetchFromGitHub,
   stdenv,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "delve";
   version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "go-delve";
     repo = "delve";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tFd8g866nRSNUVNz+6SM6YLl4ys3AUP3c8eT1kWbjKY=";
   };
 
@@ -24,6 +25,11 @@ buildGoModule rec {
 
   subPackages = [ "cmd/dlv" ];
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   hardeningDisable = [ "fortify" ];
 
   preCheck = ''
@@ -44,11 +50,17 @@ buildGoModule rec {
     ln $out/bin/dlv $out/bin/dlv-dap
   '';
 
+  # delve doesn't support --version
+  doInstallCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Debugger for the Go programming language";
     homepage = "https://github.com/go-delve/delve";
+    changelog = "https://github.com/go-delve/delve/blob/v${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ vdemeester ];
     license = lib.licenses.mit;
     mainProgram = "dlv";
   };
-}
+})
