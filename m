From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixf,nixt: specify meta.pkgConfigModules
Date: Wed, 30 Sep 2026 10:12:56 +0000
Message-ID: <568564.patch.47137b9396c4@nixpkgs.nixlore.dev>
In-Reply-To: <568564@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564/commits/47137b9396c42a634cddfffbd2e10c7da8e45c04
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/language-servers/nixd/default.nix          | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 2df99b4665de..972edc9260b5 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -85,14 +85,12 @@ in
         nlohmann_json
       ];
 
-      passthru.tests.pkg-config = testers.hasPkgConfigModules {
-        package = nixf;
-        moduleNames = [ "nixf" ];
-      };
+      passthru.tests.pkg-config = testers.testMetaPkgConfig nixf;
 
       meta = common.meta // {
         description = "Nix language frontend, parser & semantic analysis";
         mainProgram = "nixf-tidy";
+        pkgConfigModules = [ "nixf" ];
       };
     }
   );
@@ -118,13 +116,11 @@ in
         boost
       ];
 
-      passthru.tests.pkg-config = testers.hasPkgConfigModules {
-        package = nixt;
-        moduleNames = [ "nixt" ];
-      };
+      passthru.tests.pkg-config = testers.testMetaPkgConfig nixt;
 
       meta = common.meta // {
         description = "Supporting library that wraps C++ nix";
+        pkgConfigModules = [ "nixt" ];
       };
     }
   );
