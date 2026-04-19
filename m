From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus_cplusplus: enable parallel building
Date: Sun, 19 Apr 2026 10:21:22 +0000
Message-ID: <511347.patch.560e9f3b31a0@nixpkgs.nixlore.dev>
In-Reply-To: <511347@nixpkgs.nixlore.dev>
References: <511347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511347/commits/560e9f3b31a0baf6dd4020220c913bc0d390e4f0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with 8 cores.
---
 pkgs/by-name/db/dbus_cplusplus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbus_cplusplus/package.nix b/pkgs/by-name/db/dbus_cplusplus/package.nix
index 49ccea6c2347..fdeccefdebbd 100644
--- a/pkgs/by-name/db/dbus_cplusplus/package.nix
+++ b/pkgs/by-name/db/dbus_cplusplus/package.nix
@@ -74,6 +74,8 @@ stdenv.mkDerivation rec {
     "--disable-examples"
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = "https://dbus-cplusplus.sourceforge.net";
     description = "C++ API for D-BUS";
