From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nexttrace: modernize
Date: Sat, 14 Nov 2026 08:23:24 +0000
Message-ID: <588014.patch.4a735e09aaae@nixpkgs.nixlore.dev>
In-Reply-To: <588014@nixpkgs.nixlore.dev>
References: <588014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588014/commits/4a735e09aaae990189957381f911e82c1f4f1bb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexttrace/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nexttrace/package.nix b/pkgs/by-name/ne/nexttrace/package.nix
index 8f8112a5c605..5499305e3062 100644
--- a/pkgs/by-name/ne/nexttrace/package.nix
+++ b/pkgs/by-name/ne/nexttrace/package.nix
@@ -12,9 +12,10 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "nxtrace";
     repo = "NTrace-core";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-wcS/HgErLkP3YhWeHujtjJU3c/5GrW0vl2IrnYuWAPs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wcS/HgErLkP3YhWeHujtjJU3c/5GrW0vl2IrnYuWAPs=";
   };
+
   vendorHash = "sha256-SRrWYyv8aDOBtGPSHat8umNArrIn+henPwb1l5JRN3s=";
 
   buildInputs = [ libpcap ];
@@ -23,8 +24,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/nxtrace/NTrace-core/config.Version=v${finalAttrs.version}"
+    "-X=github.com/nxtrace/NTrace-core/config.Version=v${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -34,6 +34,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Open source visual route tracking CLI tool";
     homepage = "https://www.nxtrace.org/";
+    changelog = "https://github.com/nxtrace/NTrace-core/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sharzy ];
     mainProgram = "nexttrace";
