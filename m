From: "Dmitry Moskowski" <me@corpix.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcb2gcode: fix finding boost
Date: Fri, 22 Aug 2025 19:27:29 +0000
Message-ID: <435959.patch.f21aab67183b@nixpkgs.nixlore.dev>
In-Reply-To: <435959@nixpkgs.nixlore.dev>
References: <435959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435959/commits/f21aab67183b28df3663c9762fb835179643b68a
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcb2gcode/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pc/pcb2gcode/package.nix b/pkgs/by-name/pc/pcb2gcode/package.nix
index 3d0cc9ef7069..06ea18078fdb 100644
--- a/pkgs/by-name/pc/pcb2gcode/package.nix
+++ b/pkgs/by-name/pc/pcb2gcode/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-c5YabBqZn6ilIkF3lifTsYyLZMsZN21jDj1hNu0PRAc=";
   };
 
+  configureFlags = [
+    (lib.withFeatureAs true "boost" boost.dev)
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
