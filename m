From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/50] perlPackages.MooXLogAny: init at 0.004004
Date: Fri, 08 Aug 2025 17:24:23 +0000
Message-ID: <432054.patch.496d2130ca94@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/496d2130ca943022835736ce6615ff64b2fbe98e
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fafd5eedfc34..35bdc795e42f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23512,6 +23512,30 @@ with self;
     };
   };
 
+  MooXLogAny = buildPerlPackage {
+    pname = "MooX-Log-Any";
+    version = "0.004004";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/C/CA/CAZADOR/MooX-Log-Any-0.004004.tar.gz";
+      hash = "sha256-Khr6DzpBHiipJYzKvixbXWR6vCny+/W+n/ryKG6DBTQ=";
+    };
+    propagatedBuildInputs = [
+      LogAny
+      Moo
+    ];
+    checkInputs = [
+      IO
+      PathTools
+    ];
+    meta = {
+      description = "Role to add Log::Any";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   MooXOptions = buildPerlPackage {
     pname = "MooX-Options";
     version = "4.103";
