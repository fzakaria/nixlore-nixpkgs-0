From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: split man & doc outputs
Date: Mon, 09 Feb 2026 13:19:48 +0000
Message-ID: <488726.patch.8e387a4a698a@nixpkgs.nixlore.dev>
In-Reply-To: <488726@nixpkgs.nixlore.dev>
References: <488726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488726/commits/8e387a4a698a6b252cab1a37251e799d5218ffe5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartmontools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 4d3df0776b9a..c20309345a91 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -50,6 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-update-smart-drivedb"
   ];
 
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [ systemdLibs ];
   enableParallelBuilding = true;
