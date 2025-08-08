From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/50] perlPackages.LemonldapNGHandler: init at 2.21.2
Date: Fri, 08 Aug 2025 17:24:37 +0000
Message-ID: <432054.patch.41dceb0d2b85@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/41dceb0d2b85e1f6d4b77490ab9d54e7392abaf1
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0ee3fba9413e..1c519b7470e1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18914,6 +18914,38 @@ with self;
     };
   };
 
+  LemonldapNGHandler = buildPerlPackage {
+    pname = "Lemonldap-NG-Handler";
+    version = "2.21.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/C/CO/COUDOT/Lemonldap-NG-Handler-2.21.2.tar.gz";
+      hash = "sha256-r4vuJgCZ77zYo/JNLtJpMhfPfLMguB+xEvp5Rg+UXn8=";
+    };
+    buildInputs = [
+      Env
+      IO
+      PathTools
+      TestPod
+      TimeFake
+    ];
+    propagatedBuildInputs = [
+      CacheMemcached
+      HTTPMessage
+      LWP
+      LemonldapNGCommon
+      Mouse
+      SOAPLite
+      URI
+    ];
+    meta = {
+      description = "The Apache protection module part of Lemonldap::NG Web-SSO system";
+      homepage = "https://lemonldap-ng.org/";
+      license = with lib.licenses; [
+        gpl2Plus
+      ];
+    };
+  };
+
   LEOCHARRECLI = buildPerlPackage {
     pname = "LEOCHARRE-CLI";
     version = "1.19";
