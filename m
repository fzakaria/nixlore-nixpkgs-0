From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papis: fix isbn importer by upstream patch
Date: Mon, 03 Aug 2026 11:20:27 +0000
Message-ID: <548778.patch.2e715183e51d@nixpkgs.nixlore.dev>
In-Reply-To: <548778@nixpkgs.nixlore.dev>
References: <548778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548778/commits/2e715183e51dc3bc787180cf41a135006b6f0885
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/papis/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 4eb60b37b24d..0193b0caf8e6 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -139,6 +139,11 @@ buildPythonPackage (finalAttrs: {
       url = "https://github.com/papis/papis/commit/15cae5986ae9dec75c7d103757adbd73c39feb89.patch?full_index=1";
       hash = "sha256-kuVZdOd+H99TinM7yAs7NJrfw7rOPyxDlSaT0P2NeC4=";
     })
+    # Commit ae77020: feat: show error instead of raising when missing isbnlib
+    (fetchpatch2 {
+      url = "https://github.com/papis/papis/commit/ae77020dcb3d44613f66c69e3ba86d55e2f2cb3e.patch?full_index=1";
+      hash = "sha256-BewySBqLoV8ID62vmT4lgRxrQVVXBIUgwpbEaTUy+X8=";
+    })
   ];
 
   meta = {
