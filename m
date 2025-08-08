From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/50] perlPackages.NetFacebookOauth2: init at 0.12
Date: Fri, 08 Aug 2025 17:24:05 +0000
Message-ID: <432054.patch.07849f2ccaca@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/07849f2ccaca2008405712073dd04d5b92bdb13f
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a788246e7834..034252d944ed 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25639,6 +25639,37 @@ with self;
     };
   };
 
+  NetFacebookOauth2 = buildPerlPackage {
+    pname = "Net-Facebook-Oauth2";
+    version = "0.12";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MAMOD/Net-Facebook-Oauth2-0.12.tar.gz";
+      hash = "sha256-+XqXoct+sfuOXRFadMBYtGJkaht+pDIn7SzYAR9YAiU=";
+    };
+    buildInputs = [
+      Plack
+      TestException
+      TestMockModule
+      TestMockObject
+      TestRequires
+      TestTCP
+    ];
+    propagatedBuildInputs = [
+      JSONMaybeXS
+      LWP
+      LWPProtocolHttps
+      URI
+    ];
+    meta = {
+      description = "A simple Perl wrapper around Facebook OAuth 2.0 protocol";
+      homepage = "https://github.com/mamod/Net-Facebook-Oauth2";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   NetFastCGI = buildPerlPackage {
     pname = "Net-FastCGI";
     version = "0.14";
