From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwchem: split output -> out, dev
Date: Wed, 10 Sep 2025 14:14:10 +0000
Message-ID: <441787.patch.38d6776e9c4b@nixpkgs.nixlore.dev>
In-Reply-To: <441787@nixpkgs.nixlore.dev>
References: <441787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441787/commits/38d6776e9c4be56248b69b812e623ff68f2f0f99
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedBuildInputs creates a trivial dependence
on "-dev" inputs, that can be eliminated by split
the output. Reduce the runtime closure: 1.3 GB -> 666 MB
---
 pkgs/applications/science/chemistry/nwchem/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
index 282a53996e6b..3c6e623561d8 100644
--- a/pkgs/applications/science/chemistry/nwchem/default.nix
+++ b/pkgs/applications/science/chemistry/nwchem/default.nix
@@ -62,6 +62,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-2qc4kLb/WmUJuJGonIyS7pgCfyt8yXdcpDAKU0RMY58=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     perl
     automake
