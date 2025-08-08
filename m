From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/50] perlPackages.RedisFast: init at 0.37
Date: Fri, 08 Aug 2025 17:23:56 +0000
Message-ID: <432054.patch.d898007e6872@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/d898007e68722f79d4d362d74bc30d4c3bda521f
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e2a724ddce98..dbc2c1cfcf42 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -29807,6 +29807,42 @@ with self;
     };
   };
 
+  RedisFast = buildPerlModule {
+    pname = "Redis-Fast";
+    version = "0.37";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SH/SHOGO/Redis-Fast-0.37.tar.gz";
+      hash = "sha256-9FZctiL4YR5K0q/eSAw1mAmVywZLfsUvk0/8wE2D1eI=";
+    };
+    buildInputs = [
+      pkgs.openssl
+      FileWhich
+      ModuleBuildXSUtil
+    ];
+    propagatedBuildInputs = [
+      TryTiny
+      IOSocketSSL
+    ];
+    checkInputs = [
+      pkgs.redis
+      ParallelForkManager
+      TestDeep
+      TestFatal
+      TestLeakTrace
+      TestSharedFork
+      TestTCP
+      TestUNIXSock
+    ];
+    meta = {
+      description = "Perl binding for Redis database";
+      homepage = "https://github.com/shogo82148/Redis-Fast";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   RefUtil = buildPerlPackage {
     pname = "Ref-Util";
     version = "0.204";
