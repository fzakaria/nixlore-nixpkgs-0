From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gptfdisk: split man output
Date: Sun, 08 Feb 2026 15:26:05 +0000
Message-ID: <488366.patch.047aa1cba7d5@nixpkgs.nixlore.dev>
In-Reply-To: <488366@nixpkgs.nixlore.dev>
References: <488366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488366/commits/047aa1cba7d588a1ae7bed7cb0e7b39e24cba076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gptfdisk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gp/gptfdisk/package.nix b/pkgs/by-name/gp/gptfdisk/package.nix
index f4beddbe10a5..d64d89b922c8 100644
--- a/pkgs/by-name/gp/gptfdisk/package.nix
+++ b/pkgs/by-name/gp/gptfdisk/package.nix
@@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isx86 {
     installer-simpleLabels = nixosTests.installer.simpleLabels;
   };
