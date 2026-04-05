From: "skewballfox" <joshua.ferguson@noetic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] taws: init at 1.2.1
Date: Sun, 05 Apr 2026 00:43:31 +0000
Message-ID: <506812.patch.e2ae4d1b18cd@nixpkgs.nixlore.dev>
In-Reply-To: <506812@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812/commits/e2ae4d1b18cd373f48de3229ba4660823d8e99b3
X-GitHub-Login: skewballfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taws/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
index 23350e8dcdf1..f0ed6e11fba7 100644
--- a/pkgs/by-name/ta/taws/package.nix
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -5,11 +5,11 @@
   pkg-config,
   openssl,
   makeWrapper,
-  ssm-session-manager-plugin  ? null,
+  ssm-session-manager-plugin ? null,
   stdenv,
   testers,
   nix-update-script,
-  taws
+  taws,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,9 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ ssm-session-manager-plugin ]}
   '';
 
-
-  
-
   # adapting the test from k9s since it's a similar tool
   passthru = {
     tests.version = testers.testVersion {
