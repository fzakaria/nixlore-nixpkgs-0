From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter335: fix crash when creating a new project
Date: Thu, 09 Apr 2026 19:18:26 +0000
Message-ID: <508402.patch.03bbab5113b3@nixpkgs.nixlore.dev>
In-Reply-To: <508402@nixpkgs.nixlore.dev>
References: <508402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508402/commits/03bbab5113b3f8d5a3ec63ab295b3904525ac815
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index eaa6ef2f5bf3..093664af2a70 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir --parents packages/flutter_tools/.dart_tool
     ln --symbolic ${flutter-tools.pubcache}/package_config.json packages/flutter_tools/.dart_tool/package_config.json
   ''
-  + lib.optionalString (lib.versionOlder version "3.33") ''
+  + lib.optionalString (lib.versionOlder version "3.36") ''
     echo -n "${version}" > version
   ''
   + ''
