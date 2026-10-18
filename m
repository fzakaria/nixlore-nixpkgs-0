From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memogram: 0.5.0 -> 26.10.0
Date: Sun, 18 Oct 2026 13:13:30 +0000
Message-ID: <575603.patch.ce124c05d521@nixpkgs.nixlore.dev>
In-Reply-To: <575603@nixpkgs.nixlore.dev>
References: <575603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575603/commits/ce124c05d521ef20827721eea526ced86b5a6b24
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.3.0 (deepseek-flash)
---
 pkgs/by-name/me/memogram/package.nix | 33 ++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/memogram/package.nix b/pkgs/by-name/me/memogram/package.nix
index 9dc9c1f8e5e1..7d81423e29f8 100644
--- a/pkgs/by-name/me/memogram/package.nix
+++ b/pkgs/by-name/me/memogram/package.nix
@@ -1,30 +1,49 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
+  gitMinimal,
   nix-update-script,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "memogram";
-  version = "0.5.0";
+  version = "26.10.0";
 
   src = fetchFromGitHub {
     owner = "usememos";
     repo = "telegram-integration";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kXn3m7o+WqxONUUiy6PVfdJfKuo9hJfpaAaXQx0LsnU=";
+    tag = finalAttrs.version;
+    hash = "sha256-OHJnyQZc9KjDe2Y7ljALDCypbzHcupxT3f3SUajQIYk=";
   };
 
-  vendorHash = "sha256-aSq+wjWZUK4Rh7bw9NqqxnD9H3X+EgMF6F4w+SUtm70=";
+  vendorHash = "sha256-eQ2vAUWFPoe6YX+gZ0cs0CJP88b3IQmSZKMZ6A58GWk=";
+
+  nativeBuildInputs = [ gitMinimal ];
 
   subPackages = [ "bin/memogram" ];
 
+  # Mirrors the default checkPhase, but tests every package rather than only
+  # subPackages: the unit and release-script tests live in the other packages.
+  checkPhase = ''
+    runHook preCheck
+    # As in the default checkPhase, in case tests reference test assets
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    go test ./...
+    runHook postCheck
+  '';
+
+  # memogram rejects builds whose version does not follow its YY.MM.N scheme,
+  # and a Go build without VCS metadata cannot derive the version itself.
+  ldflags = [ "-X github.com/usememos/memogram/internal/version.Version=${finalAttrs.version}" ];
+
+  __structuredAttrs = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Easy to use integration service for syncing messages and images from a Telegram bot into your Memos";
     homepage = "https://github.com/usememos/telegram-integration";
-    changelog = "https://github.com/usememos/telegram-integration/releases/v${finalAttrs.version}";
+    changelog = "https://github.com/usememos/telegram-integration/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ merrkry ];
     mainProgram = "memogram";
