From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildNpmPackage: remove double dependencies on nodejs+nodejs-slim
Date: Thu, 21 May 2026 10:10:07 +0000
Message-ID: <522606.patch.8bd4119182ce@nixpkgs.nixlore.dev>
In-Reply-To: <522606@nixpkgs.nixlore.dev>
References: <522606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522606/commits/8bd4119182cec66df29661bea215828c4f448556
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/build-npm-package/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 0645432a0df6..1e316d1be9c6 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -4,7 +4,6 @@
   fetchNpmDeps,
   buildPackages,
   nodejs,
-  nodejs-slim,
   cctools,
 }@topLevelArgs:
 
@@ -102,7 +101,7 @@ lib.extendMkDerivation {
           (if npmConfigHook != null then npmConfigHook else npmHooks.npmConfigHook)
           (if npmBuildHook != null then npmBuildHook else npmHooks.npmBuildHook)
           (if npmInstallHook != null then npmInstallHook else npmHooks.npmInstallHook)
-          nodejs-slim.python
+          nodejs.python
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
       buildInputs = buildInputs ++ [ nodejs ];
