From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/50] perlPackages.LWPProtocolPSGI: init at 0.11
Date: Fri, 08 Aug 2025 17:24:07 +0000
Message-ID: <432054.patch.9449b842bada@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/9449b842bada7d0d5022ed52049ff41720432af3
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2552d1175bff..890fcb5da589 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20252,6 +20252,34 @@ with self;
     };
   };
 
+  LWPProtocolPSGI = buildPerlModule {
+    pname = "LWP-Protocol-PSGI";
+    version = "0.11";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/LWP-Protocol-PSGI-0.11.tar.gz";
+      hash = "sha256-pLxy9DdoQ/z7Je1UMjLokhM00TYp8kUYWZxEGUwacxI=";
+    };
+    buildInputs = [
+      ModuleBuildTiny
+    ];
+    propagatedBuildInputs = [
+      LWP
+      Parent
+      Plack
+    ];
+    checkInputs = [
+      TestRequires
+    ];
+    meta = {
+      description = "Override LWP's HTTP/HTTPS backend with your own PSGI application";
+      homepage = "https://github.com/miyagawa/LWP-Protocol-PSGI";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   LWPUserAgentCached = buildPerlPackage {
     pname = "LWP-UserAgent-Cached";
     version = "0.08";
