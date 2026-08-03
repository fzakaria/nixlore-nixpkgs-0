From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marisa: fix pythonMetadataCheckPhase
Date: Mon, 03 Aug 2026 09:43:51 +0000
Message-ID: <548740.patch.3335317de576@nixpkgs.nixlore.dev>
In-Reply-To: <548740@nixpkgs.nixlore.dev>
References: <548740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548740/commits/3335317de5763b409e26e1115868e53c9c197d05
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marisa/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/marisa/default.nix b/pkgs/development/python-modules/marisa/default.nix
index 10d7a790ad21..0f2e02d25294 100644
--- a/pkgs/development/python-modules/marisa/default.nix
+++ b/pkgs/development/python-modules/marisa/default.nix
@@ -13,6 +13,13 @@ buildPythonPackage {
 
   patches = marisa.patches or [ ];
 
+  # fix The 'marisa' derivation has version '0.3.1' but .dist-info/METADATA specifies version '0.0.0'.
+  postPatch = ''
+    substituteInPlace bindings/python/setup.py --replace-fail \
+      'setup(name = "marisa",' \
+      'setup(name = "marisa", version = "${marisa.version}"',
+  '';
+
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ swig ];
