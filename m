From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/udev: generate hwdb.bin with a stable --root
Date: Wed, 02 Sep 2026 22:24:29 +0000
Message-ID: <559306.patch.968b89db2634@nixpkgs.nixlore.dev>
In-Reply-To: <559306@nixpkgs.nixlore.dev>
References: <559306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559306/commits/968b89db26344e0c98d63e725643ff3c0a29c8ff
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-hwdb v3 stores each source filename. --root=$(pwd) puts the
Nix build directory in those names, so two builders can produce
different NAR hashes for the same derivation (#558933).

Use $out as --root, then move the resulting hwdb.bin to $out. The
store path is fixed before the build.

Resolves #558933

Assisted-by: Grok Build (xAI Grok 4.6)
---
 nixos/modules/services/hardware/udev.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 1f28286b059d..ff7b7fb55450 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -175,21 +175,25 @@ let
         packages = lib.unique (map toString ([ udev ] ++ cfg.packages));
       }
       ''
-        mkdir -p etc/udev/hwdb.d
+        mkdir -p $out/etc/udev/hwdb.d
         for i in $packages; do
           echo "Adding hwdb files for package $i"
           for j in $i/{etc,lib}/udev/hwdb.d/*; do
             # This must be a copy, not a symlink, because --root below will chase links within the root argument.
-            cp $j etc/udev/hwdb.d/$(basename $j)
+            cp $j $out/etc/udev/hwdb.d/$(basename $j)
           done
         done
 
         echo "Generating hwdb database..."
         # hwdb --update doesn't return error code even on errors!
-        res="$(${pkgs.buildPackages.systemd}/bin/systemd-hwdb --root=$(pwd) update 2>&1)"
+        # v3 hwdb.bin stores each source filename. $out is a stable prefix;
+        # $(pwd) would embed the build directory (NixOS/nixpkgs#558933).
+        res="$(${pkgs.buildPackages.systemd}/bin/systemd-hwdb --root=$out update 2>&1)"
         echo "$res"
         [ -z "$(echo "$res" | egrep '^Error')" ]
-        mv etc/udev/hwdb.bin $out
+        mv $out/etc/udev/hwdb.bin $NIX_BUILD_TOP/hwdb.bin
+        rm -rf $out
+        mv $NIX_BUILD_TOP/hwdb.bin $out
       '';
 
   compressFirmware =
