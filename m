From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/50] perlPackages.TypesDateTime: init at 0.002
Date: Fri, 08 Aug 2025 17:24:21 +0000
Message-ID: <432054.patch.c57899f2e4da@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/c57899f2e4da4439519147c90f01c0fa3f188213
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a665eb85aa9c..c7bc27202c1e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -37884,6 +37884,35 @@ with self;
     };
   };
 
+  TypesDateTime = buildPerlPackage {
+    pname = "Types-DateTime";
+    version = "0.002";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Types-DateTime-0.002.tar.gz";
+      hash = "sha256-rNS7tVzI466nYFLN65QwHrh1OxiCDcOXldOu3Mqqip0=";
+    };
+    propagatedBuildInputs = [
+      DateTime
+      DateTimeLocale
+      DateTimeTimeZone
+      ModuleRuntime
+      TypeTiny
+    ];
+    checkInputs = [
+      DateTimeFormatISO8601
+      Moose
+      TestModern
+    ];
+    meta = {
+      description = "Type constraints and coercions for datetime objects";
+      homepage = "https://github.com/tobyink/p5-types-datetime";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   TypesSerialiser = buildPerlPackage {
     pname = "Types-Serialiser";
     version = "1.01";
