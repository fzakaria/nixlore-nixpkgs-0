From: "tonybanters" <tonybanters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxwm: 0.11.3 -> 0.12.0
Date: Sun, 17 May 2026 05:15:07 +0000
Message-ID: <521162.patch.81198bd29401@nixpkgs.nixlore.dev>
In-Reply-To: <521162@nixpkgs.nixlore.dev>
References: <521162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521162/commits/81198bd2940150cde90cc44349a59a804f26aeed
X-GitHub-Login: tonybanters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxwm/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index c6872949943b..aa3d944000aa 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
-  zig_0_15,
+  zig_0_16,
   pkg-config,
   libx11,
   libxft,
@@ -14,17 +15,24 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxwm";
-  version = "0.11.3";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "tonybanters";
     repo = "oxwm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W6muqajSk9UR646ZmLkx/wWfiaWLo+d1lJMiLm82NC8=";
+    hash = "sha256-N0uKA51AR0YFUcp6MdIiJS5HtHobSaDdXPRrMEOCSEM=";
   };
 
+  deps = callPackage ./build.zig.zon.nix { };
+
+  zigBuildFlags = [
+    "--system"
+    "${finalAttrs.deps}"
+  ];
+
   nativeBuildInputs = [
-    zig_0_15.hook
+    zig_0_16.hook
     pkg-config
   ];
 
