From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.prometheus-fastapi-instrumenter: make doCheck a bit more accurate
Date: Mon, 06 Jul 2026 07:33:58 +0000
Message-ID: <538898.patch.e21c09a7680e@nixpkgs.nixlore.dev>
In-Reply-To: <538898@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898/commits/e21c09a7680e5a4928c7835e6eaa58c797188c90
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus-fastapi-instrumentator/default.nix               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
index 7616e6c2ea3d..fb80a0fdd954 100644
--- a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
+++ b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   # numerous test failures on Darwin
-  doCheck = stdenv.hostPlatform.isLinux;
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   pythonImportsCheck = [ "prometheus_fastapi_instrumentator" ];
 
