From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tlsx: add nix-update-script
Date: Sun, 23 Aug 2026 09:13:41 +0000
Message-ID: <555686.patch.4b5a668c607c@nixpkgs.nixlore.dev>
In-Reply-To: <555686@nixpkgs.nixlore.dev>
References: <555686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555686/commits/4b5a668c607c8c3bad9eaedc30141b055cd5bfa3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index 0466303ea928..10fd657a3cbc 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -33,6 +34,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "TLS grabber focused on TLS based data collection";
     longDescription = ''
