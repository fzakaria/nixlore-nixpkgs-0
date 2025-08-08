From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/50] perlPackages.TypesUUID: init at 0.007
Date: Fri, 08 Aug 2025 17:24:28 +0000
Message-ID: <432054.patch.e46326ca66b0@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/e46326ca66b0fb62a60362611863579d7a830d93
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fb6a8f99f226..f8089155ec83 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38054,6 +38054,30 @@ with self;
     };
   };
 
+  TypesUUID = buildPerlPackage {
+    pname = "Types-UUID";
+    version = "0.004";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Types-UUID-0.004.tar.gz";
+      hash = "sha256-eTfkt0wxN9yd8OnWkaXq5wQWTrbmCIx7qOLvy8DHIjc=";
+    };
+    propagatedBuildInputs = [
+      TypeTiny
+      UUIDTiny
+    ];
+    checkInputs = [
+      URI
+    ];
+    meta = {
+      description = "Type constraints for UUIDs";
+      homepage = "https://github.com/tobyink/p5-types-uuid";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   UNIVERSALcan = buildPerlPackage {
     pname = "UNIVERSAL-can";
     version = "1.20140328";
