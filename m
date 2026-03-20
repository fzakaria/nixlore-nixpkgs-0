From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] asahi-btsync: 0.2.0 -> 0.2.5
Date: Fri, 20 Mar 2026 06:36:11 +0000
Message-ID: <501539.patch.f9feb024448c@nixpkgs.nixlore.dev>
In-Reply-To: <501539@nixpkgs.nixlore.dev>
References: <501539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501539/commits/f9feb024448c9e684ea60e0302b24f0add8ba0cc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds newly requried dbus packages to allow integration with bluez
---
 pkgs/by-name/as/asahi-btsync/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-btsync/package.nix b/pkgs/by-name/as/asahi-btsync/package.nix
index 132e88cbd838..2c4f9bb415f8 100644
--- a/pkgs/by-name/as/asahi-btsync/package.nix
+++ b/pkgs/by-name/as/asahi-btsync/package.nix
@@ -3,20 +3,25 @@
   fetchCrate,
   rustPlatform,
   nix-update-script,
+  pkg-config,
+  dbus,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asahi-btsync";
-  version = "0.2.0";
+  version = "0.2.5";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-jp05WcwY1cWh4mBQj+3jRCZoG32OhDvTB84hOAGemX8=";
+    hash = "sha256-lAfbr2D6dITdlFCbz++OVz2SxYGapiZtrNjeBruBDJ8=";
   };
 
-  cargoHash = "sha256-gGWhi0T7xDIsbzfw/KL3TSneLvQaiz/2xbpHeZt1i3I=";
+  cargoHash = "sha256-80B47vRUgb+QWYoxqPWk1gCdWFM5bIxq0tR5FpssRQ4=";
   cargoDepsName = finalAttrs.pname;
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dbus ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
