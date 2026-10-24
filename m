From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ubootPythonTools.dtoc: fix build
Date: Sat, 24 Oct 2026 21:33:34 +0000
Message-ID: <578510.patch.8dadf847de51@nixpkgs.nixlore.dev>
In-Reply-To: <578510@nixpkgs.nixlore.dev>
References: <578510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578510/commits/8dadf847de51c076484b0ae3c7ed51c709736190
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dtc installs the libfdt Python module with meson, without dist-info
metadata, so the runtime deps check can't find pylibfdt.

Assisted-by: claude-opus-5-5
---
 pkgs/misc/uboot/python.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/uboot/python.nix b/pkgs/misc/uboot/python.nix
index dc81ec04f37f..2df86f451952 100644
--- a/pkgs/misc/uboot/python.nix
+++ b/pkgs/misc/uboot/python.nix
@@ -69,6 +69,9 @@ rec {
         u_boot_pylib
       ];
 
+    # libfdt (dtc) is installed by meson without dist-info metadata
+    pythonRemoveDeps = [ "pylibfdt" ];
+
     pythonImportsCheck = [ "dtoc" ];
   };
 
