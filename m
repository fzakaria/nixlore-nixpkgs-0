From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] openshadinglanguage: fix not propagating openimageio
Date: Sat, 08 Nov 2025 15:33:26 +0000
Message-ID: <459786.patch.1982e06bb2f7@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/1982e06bb2f72b8de3ce76babab0140d7c2700dd
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the Python lib fails to import.
---
 pkgs/by-name/op/openshadinglanguage/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index f905ef8ccefe..7623cf177d69 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -79,6 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ];
 
+  propagatedBuildInputs = [
+    python3Packages.openimageio
+  ];
+
   postFixup = ''
     substituteInPlace "$out"/lib/pkgconfig/*.pc \
       --replace '=''${exec_prefix}//' '=/'
