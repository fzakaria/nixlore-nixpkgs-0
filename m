From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torchao: disable on aarch64-linux
Date: Tue, 24 Feb 2026 23:35:52 +0000
Message-ID: <493844.patch.9aed72bc3ee3@nixpkgs.nixlore.dev>
In-Reply-To: <493844@nixpkgs.nixlore.dev>
References: <493844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493844/commits/9aed72bc3ee361ab70b339286da0c146bab37185
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchao/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 8f546dcd71a9..3edd4c19fe7e 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -345,5 +345,9 @@ buildPythonPackage (finalAttrs: {
       GaetanLepage
       sarahec
     ];
+    badPlatforms = [
+      # Many tests failing and hanging indefinitely
+      "aarch64-linux"
+    ];
   };
 })
