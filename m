From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] perlPackages.Later: 0.21 -> 4.00
Date: Mon, 02 Mar 2026 09:00:53 +0000
Message-ID: <495754.patch.fd23feb31f68@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/fd23feb31f685243213f57dce09a3df1687a1a7e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependencies:
perlPackages.LogReport: init at 1.44
perlPackages.LogReportOptional: init at 1.08
perlPackages.StringPrint: init at 1.02
---
 pkgs/top-level/perl-packages.nix | 73 ++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 02e9f7f0c89c..0de0a5267084 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18745,12 +18745,14 @@ with self;
   };
 
   Later = buildPerlPackage {
-    version = "0.21";
+    version = "4.00";
     pname = "Object-Realize-Later";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARKOV/Object-Realize-Later-0.21.tar.gz";
-      hash = "sha256-j3uWQMyONOqSvPbAEEmgPBReDrRuViJ14o3d06jW2Nk=";
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Object-Realize-Later-4.00.tar.gz";
+      hash = "sha256-xHU9WjXxR+7eCc29Xm1ifd472qq/6eVvLP9yty0Zl5s=";
     };
+    buildInputs = [ TestPod ];
+    propagatedBuildInputs = [ LogReport ];
     meta = {
       description = "Delayed creation of objects";
       license = with lib.licenses; [
@@ -40367,4 +40369,69 @@ with self;
       description = "Perl extensions for keeping data partially sorted";
     };
   };
+
+  LogReport = buildPerlPackage {
+    pname = "Log-Report";
+    version = "1.44";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Log-Report-1.44.tar.gz";
+      hash = "sha256-90fmV1/Gj1gRtlXuUWdFk/+ekPYBYULydkqM0/DvT8k=";
+    };
+    buildInputs = [ TestPod ];
+    propagatedBuildInputs = [
+      DevelGlobalDestruction
+      LogReportOptional
+      StringPrint
+    ];
+    meta = {
+      description = "report a problem, pluggable handlers and language support";
+      homepage = "http://perl.overmeer.net/CPAN/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
+  LogReportOptional = buildPerlPackage {
+    pname = "Log-Report-Optional";
+    version = "1.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/Log-Report-Optional-1.08.tar.gz";
+      hash = "sha256-d7JI1M9/7Kp+hlkw5y3wudWzMzWNAMW9ReLHHV3xE60=";
+    };
+    buildInputs = [ TestPod ];
+    propagatedBuildInputs = [ StringPrint ];
+    meta = {
+      description = "Log::Report in its lightest form";
+      homepage = "http://perl.overmeer.net/CPAN/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
+  StringPrint = buildPerlPackage {
+    pname = "String-Print";
+    version = "1.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MA/MARKOV/String-Print-1.02.tar.gz";
+      hash = "sha256-MElTZIZFnjjh15HAfOAiMmqRowK+rwHc2w57cDpdpsw=";
+    };
+    buildInputs = [ TestPod ];
+    propagatedBuildInputs = [
+      HTMLParser
+      TimeDate
+      UnicodeLineBreak
+    ];
+    meta = {
+      description = "printf extensions";
+      homepage = "http://perl.overmeer.net/CPAN/";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
 }
