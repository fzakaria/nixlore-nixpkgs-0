From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] canokey-qemu: use finalAttrs
Date: Mon, 23 Nov 2026 21:26:13 +0000
Message-ID: <592270.patch.26c7edd6f233@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/26c7edd6f2335a2519c767f3a47ea68a85c29fe9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canokey-qemu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index fc6a097b5521..fb6facbc49ae 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -6,7 +6,7 @@
   python3Packages,
   unstableGitUpdater,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "canokey-qemu";
   version = "0-unstable-2026-03-24";
   rev = "41044ec17ddb835b3e5acb385a2e429aa74af627";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "canokeys";
     repo = "canokey-qemu";
-    inherit rev;
+    inherit (finalAttrs) rev;
     fetchSubmodules = true;
     hash = "sha256-eunhMRp3HJ80kCCZbiMGNjA9b0uUMzOsSeNh61d1iJU=";
   };
@@ -82,4 +82,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ symphorien ];
   };
-}
+})
