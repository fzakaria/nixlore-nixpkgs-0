From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] perlPackages.CryptSMIME: init at 0.34
Date: Fri, 04 Dec 2026 11:34:42 +0000
Message-ID: <597471.patch.6a7f7e11d017@nixpkgs.nixlore.dev>
In-Reply-To: <597471@nixpkgs.nixlore.dev>
References: <597471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597471/commits/6a7f7e11d017aa14a5191ae73c618379e7eca246
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96b41113337dad79e5fb4932ea737aad7eaf80ac)
---
 pkgs/top-level/perl-packages.nix | 34 ++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4e946ac923fc..c29744efbcb8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7667,6 +7667,40 @@ with self;
     };
   };
 
+  CryptSMIME = buildPerlPackage {
+    pname = "Crypt-SMIME";
+    version = "0.34";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MI/MIKAGE/Crypt-SMIME-0.34.tar.gz";
+      hash = "sha256-o0DqZpNW9KAGCMbR7xQcEM4Q3OAjLpdv6Nt58W/W5TU=";
+    };
+    nativeBuildInputs = [
+      ExtUtilsCChecker
+      ExtUtilsPkgConfig
+      buildPackages.pkg-config
+    ];
+    buildInputs = [
+      pkgs.openssl
+    ];
+    checkInputs = [
+      TaintUtil
+      TestException
+      TestPod
+      TestPodCoverage
+      TestTaint
+    ];
+    strictDeps = true;
+    __structuredAttrs = true;
+    meta = {
+      description = "S/MIME message signing, verification, encryption and decryption";
+      homepage = "https://metacpan.org/pod/Crypt::SMIME";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CryptSmbHash = buildPerlPackage {
     pname = "Crypt-SmbHash";
     version = "0.12";
