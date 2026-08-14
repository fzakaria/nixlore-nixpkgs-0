From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: strip binaries in common locations
Date: Fri, 14 Aug 2026 17:32:42 +0000
Message-ID: <552718.patch.cef26c7c61d5@nixpkgs.nixlore.dev>
In-Reply-To: <552718@nixpkgs.nixlore.dev>
References: <552718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552718/commits/cef26c7c61d519cc1ebd88981bc408d582e84236
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index c337e3f5ab29..1cb65ccb2e20 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -96,6 +96,12 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
+    stripDebugList = [
+      "library/${attrs.pname}/libs"
+      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
+      "library/${attrs.pname}/bin"
+    ];
+
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
         ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
