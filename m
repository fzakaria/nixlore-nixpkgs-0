From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] perlPackages.AuthCAS: init at 1.7
Date: Tue, 01 Dec 2026 10:43:54 +0000
Message-ID: <596052.patch.1be2a659747f@nixpkgs.nixlore.dev>
In-Reply-To: <596052@nixpkgs.nixlore.dev>
References: <596052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596052/commits/1be2a659747ff32b346798a6c47893bfa560c0c0
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c1e4d28a0ac2..21915be91e8d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1533,6 +1533,33 @@ with self;
     };
   };
 
+  AuthCAS = buildPerlPackage {
+    pname = "AuthCAS";
+    version = "1.7";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/O/OS/OSALAUN/AuthCAS-1.7.tar.gz";
+      hash = "sha256-IiLrh2ZCk5I45z0X9UIRFhc78/y8TTqPnMVSCw8qL1c=";
+    };
+    propagatedBuildInputs = [
+      IOSocketSSL
+      LWP
+    ];
+    checkInputs = [
+      TestPod
+      TestPodCoverage
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      homepage = "https://sourcesup.renater.fr/projects/perlcas/";
+      description = "Client library for JA-SIG CAS 2.0 authentication server";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   ArchiveLibarchive = buildPerlPackage {
     pname = "Archive-Libarchive";
     version = "0.09";
