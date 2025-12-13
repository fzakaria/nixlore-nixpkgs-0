From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-sendxmpp: Add nixosTests
Date: Sat, 13 Dec 2025 11:25:53 +0000
Message-ID: <470410.patch.baee10e87920@nixpkgs.nixlore.dev>
In-Reply-To: <470410@nixpkgs.nixlore.dev>
References: <470410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470410/commits/baee10e879207d567d390a1978365a38ebf06da0
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-sendxmpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
index 5b0073d3c81e..a58ecfac147e 100644
--- a/pkgs/by-name/go/go-sendxmpp/package.nix
+++ b/pkgs/by-name/go/go-sendxmpp/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitLab,
   lib,
+  nixosTests,
   nix-update-script,
   versionCheckHook,
 }:
@@ -21,6 +22,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-FJjC2WU1DTP8Frk2cj9Adduxv49d9uyt4G8BotzWsYU=";
 
   passthru = {
+    tests = { inherit (nixosTests) ejabberd prosody; };
     updateScript = nix-update-script { };
   };
 
