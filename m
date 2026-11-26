From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libva: enable strictDeps
Date: Thu, 26 Nov 2026 18:30:13 +0000
Message-ID: <593754.patch.5a3b7f8adece@nixpkgs.nixlore.dev>
In-Reply-To: <593754@nixpkgs.nixlore.dev>
References: <593754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593754/commits/5a3b7f8adececa8fdaa754bdb9fd0607dc245fc3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index c5eef4cf60fb..5256ea8f6184 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
   ];
 
+  strictDeps = true;
+
   mesonFlags = lib.optionals stdenv.hostPlatform.isLinux [
     # Add FHS and Debian paths for non-NixOS applications
     "-Ddriverdir=${mesa.driverLink}/lib/dri:/usr/lib/dri:/usr/lib32/dri:/usr/lib/x86_64-linux-gnu/dri:/usr/lib/i386-linux-gnu/dri"
