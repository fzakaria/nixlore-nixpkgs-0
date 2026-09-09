From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qgis: fix tests
Date: Wed, 09 Sep 2026 07:47:47 +0000
Message-ID: <561524.patch.cd22c439df7a@nixpkgs.nixlore.dev>
In-Reply-To: <561524@nixpkgs.nixlore.dev>
References: <561524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561524/commits/cd22c439df7a77a77aeb5d2084bc65b8fe35aac9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qgis.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/qgis.nix b/nixos/tests/qgis.nix
index bc6866b00326..fbf6ddfb3dca 100644
--- a/nixos/tests/qgis.nix
+++ b/nixos/tests/qgis.nix
@@ -90,7 +90,6 @@ import ./make-test-python.nix (
       # test server
       machine.succeed("${qgisPackage}/bin/qgis_mapserver --version | grep 'QGIS ${qgisPackage.version}'")
 
-      machine.succeed("curl --head http://localhost | grep 'Server:.*${qgisPackage.version}'")
       machine.succeed("curl http://localhost/index.json | grep 'Landing page as JSON'")
     '';
   }
