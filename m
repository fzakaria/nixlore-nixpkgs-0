From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightningstream: 0.4.3 -> 1.0.2
Date: Mon, 10 Aug 2026 02:15:46 +0000
Message-ID: <550983.patch.4aaa90204357@nixpkgs.nixlore.dev>
In-Reply-To: <550983@nixpkgs.nixlore.dev>
References: <550983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550983/commits/4aaa9020435757f3c9d675136cfdcc862dab7fb9
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change to `finalAttrs` pattern.
`postPatch` added to inject version to `SetBuildInfo` fn used to
infer version of the tool. Previously `SetVersion` was used, but has
since been deprecated
---
 pkgs/by-name/li/lightningstream/package.nix | 22 +++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
index 25a6c4d1d1d7..c5d77f8976e7 100644
--- a/pkgs/by-name/li/lightningstream/package.nix
+++ b/pkgs/by-name/li/lightningstream/package.nix
@@ -7,27 +7,28 @@
   versionCheckHook,
   nix-update-script,
 }:
-let
-  version = "0.4.3";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "lightningstream";
-  inherit version;
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "PowerDNS";
     repo = "lightningstream";
-    tag = "v${version}";
-    hash = "sha256-gnLmqm35HHpQlglKjw57NBMs8jMAHDieWlnE3OAQR4I=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9RJOPNiso7RjjlzeRCjR6hl/er7g72oLvOqTAA+B4oc=";
   };
 
+  postPatch = ''
+    substituteInPlace cmd/lightningstream/commands/version.go \
+      --replace-fail 'bi.Main.Version' '"${finalAttrs.version}"'
+  '';
+
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
   ];
 
-  vendorHash = "sha256-wkLoaR46l+jCm3TJDflcuI2hDvluoH2o5lLIqtrVRqo=";
+  vendorHash = "sha256-19WrmUuUxkhvH8gLtGAghMUX9cjUpY4Go4KPGKwJjB0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -62,7 +63,8 @@ buildGoModule {
     description = "LMDB sync via S3 buckets";
     mainProgram = "lightningstream";
     license = lib.licenses.mit;
+    changelog = "https://github.com/PowerDNS/lightningstream/releases/tag/v${finalAttrs.version}";
     homepage = "https://doc.powerdns.com/lightningstream/latest/index.html";
     maintainers = with lib.maintainers; [ samw ];
   };
-}
+})
