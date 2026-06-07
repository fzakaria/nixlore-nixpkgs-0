From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-control: move env variable into env for structuredAttrs
Date: Sun, 07 Jun 2026 18:48:18 +0000
Message-ID: <529222.patch.aa61b7a5c7d1@nixpkgs.nixlore.dev>
In-Reply-To: <529222@nixpkgs.nixlore.dev>
References: <529222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529222/commits/aa61b7a5c7d172ec3e7dd481389973561601386b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-control/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-control/package.nix b/pkgs/by-name/fr/framework-control/package.nix
index 4c6049efe451..37fcf8b1df53 100644
--- a/pkgs/by-name/fr/framework-control/package.nix
+++ b/pkgs/by-name/fr/framework-control/package.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
-  FRAMEWORK_CONTROL_PORT = controlPort;
+  env.FRAMEWORK_CONTROL_PORT = controlPort;
 
   preBuild = ''
     pushd web
