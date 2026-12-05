From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.jupyterlite-sphinx: fix error
Date: Sat, 05 Dec 2026 10:00:54 +0000
Message-ID: <597870.patch.b09b74dee17a@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/b09b74dee17af048ac0e872dd06b1bb6902f0924
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/jupyterlite-sphinx/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
index 6adb690952da..221a3aea03dc 100644
--- a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
@@ -62,6 +62,13 @@ buildPythonPackage (finalAttrs: {
     "jupyterlite-core"
   ];
 
+  postPatch = ''
+    substituteInPlace jupyterlite_sphinx/jupyterlite_sphinx.py \
+      --replace-fail "except subprocess.CalledProcessError:" "except subprocess.CalledProcessError as e:" \
+      --replace-fail "completed_process.stdout" "e.stdout" \
+      --replace-fail "completed_process.stderr" "e.stderr"
+  '';
+
   # upstream has no tests
   doCheck = false;
 
