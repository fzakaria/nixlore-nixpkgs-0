From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/50] perlPackages.LemonldapNGCommon: init at 2.21.2
Date: Fri, 08 Aug 2025 17:24:36 +0000
Message-ID: <432054.patch.e61ad239d271@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/e61ad239d2710bf75c8f4495a3d9e4fa7e2ad2ee
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 55 ++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4d54a8b30c67..0ee3fba9413e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18859,6 +18859,61 @@ with self;
     };
   };
 
+  LemonldapNGCommon = buildPerlPackage {
+    pname = "Lemonldap-NG-Common";
+    version = "2.21.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/C/CO/COUDOT/Lemonldap-NG-Common-2.21.2.tar.gz";
+      hash = "sha256-E2UXnTepQ4fyp4i8vu7BB2hGppiqfmGnNP3/OxNHlkE=";
+    };
+    propagatedBuildInputs = [
+      ApacheSession
+      ApacheSessionBrowseable
+      CacheCache
+      ConfigIniFiles
+      ConvertBase32
+      ConvertPEM
+      CookieBakerXS
+      CryptOpenSSLRSA
+      CryptOpenSSLX509
+      CryptRijndael
+      CryptURandom
+      DBI
+      DigestHMAC
+      EmailAddressXS
+      JSON
+      JSONXS
+      LWP
+      LWPProtocolHttps
+      LogLog4perl
+      Mouse
+      NetCIDR
+      NetSSLeay
+      Plack
+      SOAPLite
+      StringRandom
+      TimeDate
+      URI
+      perlldap
+      XMLLibXML
+    ];
+    buildInputs = [
+      IOString
+      LWPProtocolPSGI
+      MIMETools
+      TestOutput
+      TestPod
+      TimeFake
+    ];
+    meta = {
+      description = "Common files for Lemonldap::NG infrastructure";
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
