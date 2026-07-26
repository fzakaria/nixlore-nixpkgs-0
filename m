From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynfsclient: fix version
Date: Sun, 26 Jul 2026 10:24:00 +0000
Message-ID: <545904.patch.1f741a4eda22@nixpkgs.nixlore.dev>
In-Reply-To: <545904@nixpkgs.nixlore.dev>
References: <545904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545904/commits/1f741a4eda22ca7bce36410018f006aecd6015b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynfsclient/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pynfsclient/default.nix b/pkgs/development/python-modules/pynfsclient/default.nix
index 68e528c95d01..e5414b3d7b36 100644
--- a/pkgs/development/python-modules/pynfsclient/default.nix
+++ b/pkgs/development/python-modules/pynfsclient/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-9PV/RpK/rOI9jpTDy0FmkXY2Cf54vve6j1kM5dcZgV8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyNfsClient/__info__.py \
+      --replace-fail '__version__ = "0.1.5"' '__version__ = "${finalAttrs.version}"'
+  '';
+
   build-system = [ setuptools ];
 
   # Module has no tests
