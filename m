From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] perlPackages.LemonldapNGManager: init at 2.21.2
Date: Fri, 08 Aug 2025 17:24:38 +0000
Message-ID: <432054.patch.5371c13d7810@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/5371c13d781052617e4846fbb8908d2106671840
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 35 ++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1c519b7470e1..fa6b47fb9d40 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18946,6 +18946,41 @@ with self;
     };
   };
 
+  LemonldapNGManager = buildPerlPackage {
+    pname = "Lemonldap-NG-Manager";
+    version = "2.21.2";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/C/CO/COUDOT/Lemonldap-NG-Manager-2.21.2.tar.gz";
+      hash = "sha256-lm0tRzd3+3r7cj3ALqu1agpW0jDolcAQkR/s86JVwgc=";
+    };
+    buildInputs = [
+      EmailSender
+      HashMergeSimple
+      IOString
+      NetSSLeay
+      RegexpCommon
+      TestOutput
+      TestPod
+    ];
+    propagatedBuildInputs = [
+      ConvertPEM
+      CryptOpenSSLRSA
+      HTMLTemplate
+      LWP
+      LWPProtocolHttps
+      LemonldapNGCommon
+      LemonldapNGHandler
+      MIMETools
+    ];
+    meta = {
+      description = "Perl extension for managing Lemonldap::NG Web-SSO system";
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
