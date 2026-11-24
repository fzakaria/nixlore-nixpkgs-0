From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sculpin: add the real version number with `-V`
Date: Tue, 24 Nov 2026 15:16:09 +0000
Message-ID: <592617.patch.8d42cb37c5e4@nixpkgs.nixlore.dev>
In-Reply-To: <592617@nixpkgs.nixlore.dev>
References: <592617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592617/commits/8d42cb37c5e4e2c21297cba48bf0598d560ab85d
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sculpin -V` should show the real version number, e.g. `3.3.1`
instead of `dev/debug` which the default for Symfony Console
applications.`
---
 pkgs/by-name/sc/sculpin/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/sculpin/package.nix b/pkgs/by-name/sc/sculpin/package.nix
index 90adca3eab5d..f1ba6d3f3d4c 100644
--- a/pkgs/by-name/sc/sculpin/package.nix
+++ b/pkgs/by-name/sc/sculpin/package.nix
@@ -19,6 +19,13 @@ php.buildComposerProject2 rec {
 
   vendorHash = "sha256-y2W4GZNC7atxHkboNVWd2CWPDqWU2XIyWGC5Q47QqQs=";
 
+  postPatch = ''
+    substituteInPlace bin/sculpin.php \
+      --replace-fail \
+        '$application = new Application($kernel);' \
+        '$application = new Application($kernel); $application->setVersion("${version}");'
+  '';
+
   meta = {
     description = "PHP static site generator";
     license = lib.licenses.mit;
