From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/68] ockam: refactor
Date: Fri, 06 Feb 2026 21:30:11 +0000
Message-ID: <487760.patch.e36bda8947ee@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/e36bda8947eeae7dfa0255b9a008732d083cfe38
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/oc/ockam/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/oc/ockam/package.nix b/pkgs/by-name/oc/ockam/package.nix
index eac7a250ae11..1c292b27a7bb 100644
--- a/pkgs/by-name/oc/ockam/package.nix
+++ b/pkgs/by-name/oc/ockam/package.nix
@@ -9,17 +9,14 @@
   dbus,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ockam";
   version = "0.157.0";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "build-trust";
     repo = "ockam";
-    rev = "ockam_v${version}";
+    rev = "ockam_v${finalAttrs.version}";
     hash = "sha256-o895VPlUGmLUsIeOnShjCetKoS/4x0nbEKxipEbuBu4=";
   };
 
@@ -46,4 +43,4 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
