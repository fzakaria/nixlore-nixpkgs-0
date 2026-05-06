From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] tcprelay: apply review fixes
Date: Wed, 06 May 2026 19:36:41 +0000
Message-ID: <517418.patch.9501f5deb600@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/9501f5deb600bbd7f2e6dd259fa6032da2eefd83
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index 06d6f5eaa48e..dda21ee60d45 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -2,16 +2,17 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
+  finalAttrs ? { },
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "tcprelay";
   version = "0.1.0";
 
   src = fetchFromGitLab {
     owner = "overhead";
     repo = "tcp-relay";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GmYIkUBPjxKDhVlrEIFX3s0DacIoOtQWM67gkXV1H/Q=";
   };
 
@@ -20,6 +21,8 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "TCP relay written in Go";
+    homepage = "https://gitlab.com/overhead/tcp-relay";
+    changelog = "";
     license = licenses.mit;
     maintainers = with maintainers; [ shutdaun ];
     mainProgram = "tcprelay";
