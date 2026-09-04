From: "sophiebsw" <sophiebsw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] perlPackages.HTMLQuery: init at 0.09
Date: Fri, 04 Sep 2026 01:09:21 +0000
Message-ID: <559714.patch.f7ef75ecd699@nixpkgs.nixlore.dev>
In-Reply-To: <559714@nixpkgs.nixlore.dev>
References: <559714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559714/commits/f7ef75ecd699c555832235965c2d1e2ce23ee3e9
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e3be55c0989b..bd24663bb1b3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16373,6 +16373,31 @@ with self;
     };
   };
 
+  HTMLQuery = buildPerlPackage rec {
+    pname = "HTML-Query";
+    version = "0.09";
+
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KA/KAMELKEV/HTML-Query-${version}.tar.gz";
+      hash = "sha256-HZocn4rE8YmmOi3JWDg7Y0kf2/Ap7gZYoJtVqu+vMIk=";
+    };
+
+    propagatedBuildInputs = with perlPackages; [
+      Badger
+      HTMLTree
+    ];
+
+    meta = {
+      changelog = "https://metacpan.org/dist/HTML-Query/changes";
+      description = "jQuery-like selection queries for HTML::Element";
+      homepage = "https://metacpan.org/pod/HTML::Query";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   HTMLQuoted = buildPerlPackage {
     pname = "HTML-Quoted";
     version = "0.04";
