From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sish: migrate to finalAttrs
Date: Wed, 04 Feb 2026 17:35:41 +0000
Message-ID: <486990.patch.48265024338e@nixpkgs.nixlore.dev>
In-Reply-To: <486990@nixpkgs.nixlore.dev>
References: <486990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486990/commits/48265024338e426b5834cf9503faafc666d80c60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 1ce1261cd409..ca569d5c0def 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -6,14 +6,14 @@
   sish,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "sish";
   version = "2.21.1";
 
   src = fetchFromGitHub {
     owner = "antoniomika";
     repo = "sish";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-AHMga+5JLowaBJ2BvCWWamSrQNem4unIwuxd8D8vDsQ=";
   };
 
@@ -22,9 +22,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/antoniomika/sish/cmd.Commit=${src.rev}"
+    "-X=github.com/antoniomika/sish/cmd.Commit=${finalAttrs.src.tag}"
     "-X=github.com/antoniomika/sish/cmd.Date=1970-01-01"
-    "-X=github.com/antoniomika/sish/cmd.Version=${version}"
+    "-X=github.com/antoniomika/sish/cmd.Version=${finalAttrs.src.tag}"
   ];
 
   passthru.tests = {
@@ -36,9 +36,9 @@ buildGoModule rec {
   meta = {
     description = "HTTP(S)/WS(S)/TCP Tunnels to localhost";
     homepage = "https://github.com/antoniomika/sish";
-    changelog = "https://github.com/antoniomika/sish/releases/tag/v${version}";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/antoniomika/sish/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "sish";
   };
-}
+})
