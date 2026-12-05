From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] fixup! python3Packages.jupyterlite-sphinx: fix error
Date: Sat, 05 Dec 2026 10:01:01 +0000
Message-ID: <597870.patch.98b526d0e61a@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/98b526d0e61a87d10e3dece25d89218e8fe66b56
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlite-sphinx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
index 221a3aea03dc..11fbfebb3f21 100644
--- a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = ''
+    # Fix UnboundLocalError when subprocess.run(..., check=True) fails with jupyterlite_silence=True
     substituteInPlace jupyterlite_sphinx/jupyterlite_sphinx.py \
       --replace-fail "except subprocess.CalledProcessError:" "except subprocess.CalledProcessError as e:" \
       --replace-fail "completed_process.stdout" "e.stdout" \
