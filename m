From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundled-common: use structured attributes
Date: Thu, 09 Jul 2026 03:07:06 +0000
Message-ID: <539805.patch.b93d8fb3bdb0@nixpkgs.nixlore.dev>
In-Reply-To: <539805@nixpkgs.nixlore.dev>
References: <539805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539805/commits/b93d8fb3bdb03fd5697718e3a54a42f746957244
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundled-common/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 0fb92ea07928..75acf01e5df3 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -243,7 +243,7 @@ let
 
   basicEnv =
     if copyGemFiles then
-      runCommand name' basicEnvArgs ''
+      runCommand name' (basicEnvArgs // { __structuredAttrs = true; }) ''
         mkdir -p $out
         for i in $paths; do
           ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
