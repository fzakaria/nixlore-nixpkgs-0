From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfdeps: 0.2.0 -> 0.4.0
Date: Sat, 03 Oct 2026 03:09:32 +0000
Message-ID: <569654.patch.285f7e3b86c8@nixpkgs.nixlore.dev>
In-Reply-To: <569654@nixpkgs.nixlore.dev>
References: <569654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569654/commits/285f7e3b86c8c720e3b0fcdad8ec4f48fedfed0e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-wheel-build/elfdeps/releases/tag/v0.3.0
https://github.com/python-wheel-build/elfdeps/releases/tag/v0.3.1
https://github.com/python-wheel-build/elfdeps/releases/tag/0.4.0
---
 pkgs/by-name/el/elfdeps/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/elfdeps/package.nix b/pkgs/by-name/el/elfdeps/package.nix
index 3930db0abd7d..49128d63e661 100644
--- a/pkgs/by-name/el/elfdeps/package.nix
+++ b/pkgs/by-name/el/elfdeps/package.nix
@@ -7,19 +7,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "elfdeps";
-  version = "0.2.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "elfdeps";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-5CrxVmtZcBYBMXw7o58CpFopYFgXD4W/S42aow1z1Xw=";
+    tag = finalAttrs.version;
+    hash = "sha256-mQAFU87OEA4ZjfsOAnSFaoOIez7dss3x35fTDdTnm10=";
   };
 
   build-system = with python3Packages; [
-    setuptools
-    setuptools-scm
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [ python3Packages.pyelftools ];
