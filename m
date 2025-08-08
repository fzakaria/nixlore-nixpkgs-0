From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/50] perlPackages.NetOpenIDServer: init at 1.09
Date: Fri, 08 Aug 2025 17:24:06 +0000
Message-ID: <432054.patch.b204b60fe754@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/b204b60fe75471eb8f7f7430364e700523e30697
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 034252d944ed..2552d1175bff 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -27020,6 +27020,27 @@ with self;
     };
   };
 
+  NetOpenIDServer = buildPerlPackage {
+    pname = "Net-OpenID-Server";
+    version = "1.09";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RO/ROBN/Net-OpenID-Server-1.09.tar.gz";
+      hash = "sha256-SpYv9ZP2bydlAFNdvHoBjAmN/RZhaN84y+3bPCAShhc=";
+    };
+    propagatedBuildInputs = [
+      NetOpenIDCommon
+      URI
+    ];
+    meta = {
+      description = "Library for building your own OpenID server/provider";
+      homepage = "http://github.com/robn/Net-OpenID-Server";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   NetOpenSSH = buildPerlPackage {
     pname = "Net-OpenSSH";
     version = "0.84";
