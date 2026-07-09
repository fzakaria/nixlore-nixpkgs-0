From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundlerEnv: use structured attributes
Date: Thu, 09 Jul 2026 03:07:07 +0000
Message-ID: <539805.patch.0fe8db35da30@nixpkgs.nixlore.dev>
In-Reply-To: <539805@nixpkgs.nixlore.dev>
References: <539805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539805/commits/0fe8db35da30f20c0ecd80f65cf0d75b949f92f7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-env/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index a103dcd6ae7a..614c4719baca 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -102,7 +102,7 @@ else
     };
   in
   if copyGemFiles then
-    runCommand basicEnv.name bundlerEnvArgs ''
+    runCommand basicEnv.name (bundlerEnvArgs // { __structuredAttrs = true; }) ''
       mkdir -p $out
       for i in $paths; do
         ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
