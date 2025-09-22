From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] app2unit: add passthru.updateScript
Date: Mon, 22 Sep 2025 16:15:49 +0000
Message-ID: <445261.patch.574a10d5c7bb@nixpkgs.nixlore.dev>
In-Reply-To: <445261@nixpkgs.nixlore.dev>
References: <445261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445261/commits/574a10d5c7bbab67461c068d7d5ffde3cde8698e
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app2unit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index 0689a92a89e0..1bd070e7d145 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -4,6 +4,7 @@
   dash,
   scdoc,
   fetchFromGitHub,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "app2unit";
@@ -16,6 +17,8 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-7eEVjgs+8k+/NLteSBKgn4gPaPLHC+3Uzlmz6XB0930=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [ scdoc ];
 
   buildPhase = ''
