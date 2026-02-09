From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/51] hamster: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:38 +0000
Message-ID: <488870.patch.6da7e4ad316c@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/6da7e4ad316cd04e758491805b27d35e64b0f92f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hamster/package.nix b/pkgs/by-name/ha/hamster/package.nix
index 40b413cb3aa2..537356bf9f5d 100644
--- a/pkgs/by-name/ha/hamster/package.nix
+++ b/pkgs/by-name/ha/hamster/package.nix
@@ -52,7 +52,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     dbus-python
   ];
 
-  PYTHONDIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
+  env.PYTHONDIR = "${placeholder "out"}/${python3Packages.python.sitePackages}";
 
   dontWrapGApps = true;
 
