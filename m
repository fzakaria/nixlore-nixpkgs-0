From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcad: install darwin bundle
Date: Sun, 15 Feb 2026 12:01:33 +0000
Message-ID: <490644.patch.a7ae2fc2b8d1@nixpkgs.nixlore.dev>
In-Reply-To: <490644@nixpkgs.nixlore.dev>
References: <490644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490644/commits/a7ae2fc2b8d10eea0cb521fce4d81b0139eca001
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcad/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qc/qcad/package.nix b/pkgs/by-name/qc/qcad/package.nix
index 502bc3030932..029d2da5f4a0 100644
--- a/pkgs/by-name/qc/qcad/package.nix
+++ b/pkgs/by-name/qc/qcad/package.nix
@@ -79,8 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm555 release/qcad-bin $out/bin/qcad
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm555 release/QCAD.app/Contents/MacOS/QCAD $out/bin/qcad
-    mkdir -p $out/lib
+    mkdir -p $out/{Applications,bin,lib}
+    mv release/QCAD.app $out/Applications
+    ln -s $out/Applications/QCAD.app/Contents/MacOS/QCAD $out/bin/qcad
   ''
   + ''
     install -Dm555 -t $out/lib release/libspatialindexnavel${stdenv.hostPlatform.extensions.sharedLibrary}
