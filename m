From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.submitit: move setuptools to dependencies
Date: Sun, 26 Oct 2025 12:32:43 +0000
Message-ID: <455829.patch.822c35fadb7c@nixpkgs.nixlore.dev>
In-Reply-To: <455829@nixpkgs.nixlore.dev>
References: <455829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455829/commits/822c35fadb7cc373aa70592b9efbe42ee4864efb
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/facebookincubator/submitit/blob/1.5.3/submitit/core/plugins.py#L24,
setuptools is a python dependency for submitit.
---
 pkgs/development/python-modules/submitit/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
index a131e66fd255..caaac271ac45 100644
--- a/pkgs/development/python-modules/submitit/default.nix
+++ b/pkgs/development/python-modules/submitit/default.nix
@@ -22,13 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-uBlKbg1oKeUPcWzM9WxisGtpBu69eZyTetaANYpTG5E=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ flit-core ];
 
   dependencies = [
     cloudpickle
-    flit-core
+    setuptools
     typing-extensions
   ];
 
