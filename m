From: "Luca A." <me@lucaa.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setuptools-git-versioning: fix package version
Date: Mon, 04 Aug 2025 10:46:37 +0000
Message-ID: <430881.patch.d606980e6118@nixpkgs.nixlore.dev>
In-Reply-To: <430881@nixpkgs.nixlore.dev>
References: <430881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430881/commits/d606980e6118fe5ec67007118771900f03605df0
X-GitHub-Login: lucaato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: TomaSajt <TomaSajt@users.noreply.github.com>
---
 .../setuptools-git-versioning/default.nix              | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index 28c69347f248..f237e9e9934a 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "setuptools-git-versioning";
   version = "2.1.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dolfinus";
@@ -26,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-Slf6tq83LajdTnr98SuCiFIdm/6auzftnARLAOBgyng=";
   };
 
+  postPatch = ''
+    # Because the .git dir is missing, it falls back to using version 0.0.1
+    # Instead we use the version specified in the derivation
+    substituteInPlace setup.py --replace-fail \
+      'version=version_from_git(root=here, dev_template="{tag}.post{ccount}")' \
+      "version='${version}'"
+  '';
+
   build-system = [
     setuptools
   ];
