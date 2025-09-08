From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sane-backends: replace `systemd` with `systemdLibs`
Date: Mon, 08 Sep 2025 19:37:54 +0000
Message-ID: <441285.patch.bf1c73d3b17a@nixpkgs.nixlore.dev>
In-Reply-To: <441285@nixpkgs.nixlore.dev>
References: <441285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441285/commits/bf1c73d3b17a607ce3ab51db89a4e77fcd86f8f1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/backends/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 0288e4c28650..a473613ad5e7 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -17,8 +17,8 @@
   libv4l,
   net-snmp,
   curl,
-  systemd,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   libxml2,
   poppler,
   gawk,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     net-snmp
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   enableParallelBuilding = true;
