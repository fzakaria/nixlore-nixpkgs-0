From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.devtools: use `pythonRelaxDeps` to relax asttokens
Date: Sun, 11 Oct 2026 22:44:14 +0000
Message-ID: <572997.patch.be82f841a5a6@nixpkgs.nixlore.dev>
In-Reply-To: <572997@nixpkgs.nixlore.dev>
References: <572997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572997/commits/be82f841a5a672632bb5b12596b718b8e0f62f2b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devtools/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
index 71e58da5299c..06fedf67189e 100644
--- a/pkgs/development/python-modules/devtools/default.nix
+++ b/pkgs/development/python-modules/devtools/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-uy8DIP0szpo1gCm88GR32QOHZqtIQSpuxK63UNMFsn8=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'asttokens>=2.0.0,<3.0.0' 'asttokens>=2.0.0'
-  '';
+  pythonRelaxDeps = [ "asttokens" ];
 
   build-system = [ uv-build ];
 
