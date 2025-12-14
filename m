From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.gradio-client: 1.12.1 -> 2.0.1
Date: Sun, 14 Dec 2025 03:00:51 +0000
Message-ID: <470595.patch.1379ae70af0d@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/1379ae70af0d683f46b9e54298a36d45a598f3c7
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the pinned `rev`, this is exactly version 2.0.1, not unstable.
See gradio-app/gradio#12478.

Upstream issue: gradio-app/gradio#12541.

Changelog: https://github.com/gradio-app/gradio/blob/7a8894d7249ee20c2f7a896237e290e99661fd43/client/python/CHANGELOG.md
---
 .../python-modules/gradio/client.nix          | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index a13b50395ba4..d4c02beafb07 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.12.1";
+  version = "2.0.1";
   pyproject = true;
 
   # no tests on pypi
@@ -39,13 +39,25 @@ buildPythonPackage rec {
     owner = "gradio-app";
     repo = "gradio";
     # not to be confused with @gradio/client@${version}
-    tag = "gradio_client@${version}";
-    sparseCheckout = [ "client/python" ];
-    hash = "sha256-Q0sEn7trWVVWh2XNZam10axuQBiPZvq//qTIR5WJn+4=";
+    # tag = "gradio_client@${version}";
+    # TODO: switch back to a tag next release, if they tag it.
+    rev = "7a8894d7249ee20c2f7a896237e290e99661fd43"; # 2.0.1
+    sparseCheckout = [
+      "client/python"
+      "gradio/media_assets"
+    ];
+    hash = "sha256-p3okK48DJjjyvUzedNR60r5P8aKUxjE+ocb3EplZ6Uk=";
   };
 
   sourceRoot = "${src.name}/client/python";
 
+  postPatch = ''
+    # Because we set sourceRoot above, the folders "client/python"
+    # don't exist, as far as this is concerned.
+    substituteInPlace test/conftest.py \
+      --replace-fail 'from client.python.test import media_data' 'import media_data'
+  '';
+
   # upstream adds upper constraints because they can, not because the need to
   # https://github.com/gradio-app/gradio/pull/4885
   pythonRelaxDeps = [
@@ -81,6 +93,11 @@ buildPythonPackage rec {
   # ensuring we don't propagate this intermediate build
   disallowedReferences = [ gradio.sans-reverse-dependencies ];
 
+  postInstall = ''
+    mkdir -p $out/lib/gradio
+    cp -r ../../gradio/media_assets $out/lib/gradio
+  '';
+
   # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
   preCheck = ''
     cat ${./conftest-skip-network-errors.py} >> test/conftest.py
