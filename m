From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sculpin4: add the real version number with `-V`
Date: Mon, 07 Sep 2026 11:10:33 +0000
Message-ID: <560840.patch.34861e01b139@nixpkgs.nixlore.dev>
In-Reply-To: <560840@nixpkgs.nixlore.dev>
References: <560840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560840/commits/34861e01b13961d92ee670b5ccfc8780378d235c
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sculpin -V` should show the real version number, e.g. `4.0.0-alpha4`
instead of `dev/debug` which the default for Symfony Console
applications.
---
 pkgs/by-name/sc/sculpin4/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/sculpin4/package.nix b/pkgs/by-name/sc/sculpin4/package.nix
index 99c56887284e..884d78faed48 100644
--- a/pkgs/by-name/sc/sculpin4/package.nix
+++ b/pkgs/by-name/sc/sculpin4/package.nix
@@ -22,6 +22,13 @@ php.buildComposerProject2 rec {
 
   vendorHash = "sha256-V+dL22TYv6YR17Lt/0Vq0V5HslEjTXTZMSh+aKx1tsY=";
 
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
