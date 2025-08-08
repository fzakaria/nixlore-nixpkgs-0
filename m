From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/50] perlPackages.CacheLRU: init at 0.04
Date: Fri, 08 Aug 2025 17:24:10 +0000
Message-ID: <432054.patch.fe4775b67efb@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/fe4775b67efb1725be1fd6cfa863922dc9427b34
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 209032960679..1dff18476da9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3060,6 +3060,25 @@ with self;
     };
   };
 
+  CacheLRU = buildPerlPackage {
+    pname = "Cache-LRU";
+    version = "0.04";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KA/KAZUHO/Cache-LRU-0.04.tar.gz";
+      hash = "sha256-GjjWI2Xe2JMVVoqAwx9b938TML8gRjzhGjWmSJpqvcQ=";
+    };
+    checkInputs = [
+      TestRequires
+    ];
+    meta = {
+      description = "A simple, fast implementation of LRU cache in pure perl";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CacheMemcached = buildPerlPackage {
     pname = "Cache-Memcached";
     version = "1.30";
