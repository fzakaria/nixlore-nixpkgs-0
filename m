From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/44] darwin.dyld: fix install name of dsc_extractor.bundle
Date: Sat, 18 Apr 2026 19:01:49 +0000
Message-ID: <511211.patch.d8c22782d200@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/d8c22782d2008dbdbca39c9d2337bdf5e9a60f59
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/dy/dyld/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
index 2b36d104d7a2..dc20987a78fc 100644
--- a/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
+++ b/pkgs/os-specific/darwin/by-name/dy/dyld/package.nix
@@ -175,5 +175,10 @@ mkAppleDerivation {
 
   dontUseCmakeConfigure = true;
 
+  postInstall = ''
+    install_name_tool "''${!outputBin}/bin/dsc_extractor" \
+      -change @rpath/dsc_extractor.bundle "''${!outputLib}/lib/dsc_extractor.bundle"
+  '';
+
   meta.description = "Dyld-related commands for Darwin";
 }
