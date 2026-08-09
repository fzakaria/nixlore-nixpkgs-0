From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.remi: unbreak
Date: Sun, 09 Aug 2026 15:06:03 +0000
Message-ID: <550818.patch.2e95fabd9388@nixpkgs.nixlore.dev>
In-Reply-To: <550818@nixpkgs.nixlore.dev>
References: <550818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550818/commits/2e95fabd938832d9656c48042a412cdde67a798b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/340176868
---
 pkgs/development/python-modules/remi/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
index 329fbea46ffd..27fe9a191e75 100644
--- a/pkgs/development/python-modules/remi/default.nix
+++ b/pkgs/development/python-modules/remi/default.nix
@@ -31,6 +31,13 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail \
+        "'use_scm_version':{'version_scheme': 'post-release'},"\
+        "'use_scm_version':False, 'version': '${version}',"
+  '';
+
   preCheck = ''
     # for some reason, REMI already deal with these using try blocks, but they fail
     substituteInPlace test/test_widget.py \
