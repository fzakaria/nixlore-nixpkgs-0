From: "timoreo" <contact@timoreo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vagrant-virtualbox-image: Fixed quoting issue
Date: Thu, 02 Oct 2025 19:51:48 +0000
Message-ID: <448062.patch.e45022f1ae7b@nixpkgs.nixlore.dev>
In-Reply-To: <448062@nixpkgs.nixlore.dev>
References: <448062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448062/commits/e45022f1ae7b7d4f4e06c9b95de4a7a0286d274e
X-GitHub-Login: timoreo22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/vagrant-virtualbox-image.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index 47a479e98cdb..b48428c3c157 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -45,20 +45,20 @@
     VAGRANTFILE
 
     # 3. add the exported VM files
-    tar xvf ${config.system.build.virtualBoxOVA}/*.ova
+    tar xvf "${config.system.build.virtualBoxOVA}"/*.ova
 
     # 4. move the ovf to the fixed location
-    mv *.ovf box.ovf
+    mv -- *.ovf box.ovf
 
     # 5. generate OVF manifest file
-    rm *.mf
+    rm -- *.mf
     touch box.mf
     for fname in *; do
-      checksum=$(sha256sum $fname | cut -d' ' -f 1)
+      checksum=$(sha256sum "$fname" | cut -d' ' -f 1)
       echo "SHA256($fname)= $checksum" >> box.mf
     done
 
     # 6. compress everything back together
-    tar --owner=0 --group=0 --sort=name --numeric-owner -czf $out .
+    tar --owner=0 --group=0 --sort=name --numeric-owner -czf "$out" .
   '';
 }
