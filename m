From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/50] perlPackages.XMLCommonNS: init at 0.06
Date: Fri, 08 Aug 2025 17:24:14 +0000
Message-ID: <432054.patch.ba298b091e97@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/ba298b091e970d35b44c9c8773be3469336b2da1
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 232be601cead..6d14177be110 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38785,6 +38785,25 @@ with self;
     };
   };
 
+  XMLCommonNS = buildPerlPackage {
+    pname = "XML-CommonNS";
+    version = "0.06";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-CommonNS-0.06.tar.gz";
+      hash = "sha256-5bQvoAI1tBtjBlaTU1mq7np7pkpq+NRdguQKqP7zGaE=";
+    };
+    propagatedBuildInputs = [
+      XMLNamespaceFactory
+    ];
+    meta = {
+      description = "A list of commonly used namespaces";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   XMLDescent = buildPerlModule {
     pname = "XML-Descent";
     version = "1.04";
