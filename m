From: "heisfer" <heisfer@refract.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqfmt: 0-unstable-2025-07-28 -> 0.1.0
Date: Mon, 12 Jan 2026 16:49:59 +0000
Message-ID: <479420.patch.071d89c8fb05@nixpkgs.nixlore.dev>
In-Reply-To: <479420@nixpkgs.nixlore.dev>
References: <479420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479420/commits/071d89c8fb053ddbb8e4a608a585fbd62fdefdd2
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqfmt/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/jq/jqfmt/package.nix b/pkgs/by-name/jq/jqfmt/package.nix
index 2b061f39d9d1..359ecc14aed9 100644
--- a/pkgs/by-name/jq/jqfmt/package.nix
+++ b/pkgs/by-name/jq/jqfmt/package.nix
@@ -2,28 +2,25 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  nix-update-script,
 }:
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "jqfmt";
-  version = "0-unstable-2025-07-28";
+  version = "0.1.0";
 
   src = fetchFromGitHub {
     owner = "noperator";
     repo = "jqfmt";
-    rev = "74b59e03caff3ac5a8c061088d2c228a5c27b171";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3PYIyjZm265atBAfuj5aHmWoAv4H29I7gN4/rjl1d0o=";
   };
 
   vendorHash = "sha256-avpZSgQKFZxLmYGj+2Gi+wSDHnAgF0/hyp4HtoQ0ZCo=";
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
-
   meta = {
     description = "Like gofmt, but for jq";
     homepage = "https://github.com/noperator/jqfmt";
-    license = lib.licenses.mit; # Doesn't have Licence file, but Readme points to MIT
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ heisfer ];
     mainProgram = "jqfmt";
   };
-}
+})
