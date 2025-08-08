From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/50] perlPackages.AuthenWebAuthn: init at 0.005
Date: Fri, 08 Aug 2025 17:23:59 +0000
Message-ID: <432054.patch.a2ea14634d26@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a2ea14634d260ef2e3cdb7fdf3de7c22264a11e1
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 32ce900f7f69..3f1f2936c041 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2225,6 +2225,36 @@ with self;
     };
   };
 
+  AuthenWebAuthn = buildPerlPackage {
+    pname = "Authen-WebAuthn";
+    version = "0.005";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MB/MBESSON/Authen-WebAuthn-0.005.tar.gz";
+      hash = "sha256-1YO/Xay0/vGTeaskNIv+ojDMqXxOB44YNq0KQhIAAU4=";
+    };
+    buildInputs = [
+      CryptURandom
+    ];
+    propagatedBuildInputs = [
+      CBORXS
+      CryptOpenSSLX509
+      CryptX
+      HashMergeSimple
+      JSON
+      Mouse
+      NetSSLeay
+      URI
+    ];
+    meta = {
+      description = "A library to add Web Authentication support to server applications";
+      homepage = "https://github.com/LemonLDAPNG/Authen-WebAuthn";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   autobox = buildPerlPackage {
     pname = "autobox";
     version = "3.0.1";
