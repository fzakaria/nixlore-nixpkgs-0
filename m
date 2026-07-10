From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] rPackages.hdf5r: fix dependencies
Date: Fri, 10 Jul 2026 20:13:42 +0000
Message-ID: <540492.patch.c699500772f9@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/c699500772f9efe4595926373bcf399028be16bf
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1d96778b1d6d..fe215459a648 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2544,6 +2544,7 @@ let
     });
 
     hdf5r = old.hdf5r.overrideAttrs (attrs: {
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [ new.Rhdf5lib.hdf5 ];
       buildInputs = attrs.buildInputs ++ [ new.Rhdf5lib.hdf5 ];
     });
 
