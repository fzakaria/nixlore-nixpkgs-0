From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashlabel-yxwl: 1.2.1 -> 1.2.3
Date: Thu, 28 May 2026 02:15:31 +0000
Message-ID: <525091.patch.d45d7398de4a@nixpkgs.nixlore.dev>
In-Reply-To: <525091@nixpkgs.nixlore.dev>
References: <525091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525091/commits/d45d7398de4ad1ec8c601e9d796b143f7b053368
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

    /nix/store/xcdxkbfayl9xb0107pc01xk9yjsk04xg-flashlabel-yxwl-1.2.1
    ├── lib/cups/filter
    │   ├── A80/Filter/rastertolabel
    │   └── A80H/Filter/rastertolabel
    └── share/cups/model
        ├── a80hprinter.ppd.gz
        ├── a80printer.ppd.gz
        ├── a81hprinter.ppd.gz
        ├── a81printer.ppd.gz
        ├── c80hprinter.ppd.gz
        ├── c80printer.ppd.gz
        ├── d80printer.ppd.gz
        ├── d80proprinter.ppd.gz
        ├── y8printer.ppd.gz
        ├── y8proprinter.ppd.gz
        └── y80printer.ppd.gz

After:

    /nix/store/6lb6f74vlq4pqn5h7drglppb68wa0yjq-flashlabel-yxwl-1.2.3
    ├── lib/cups/filter
    │   ├── A80/Filter/rastertolabel
    │   └── A80H/Filter/rastertolabel
    └── share/cups/model
        ├── a80hprinter.ppd.gz
        ├── a80printer.ppd.gz
        ├── a81hprinter.ppd.gz
        ├── a81printer.ppd.gz
        ├── c80hprinter.ppd.gz
        ├── c80printer.ppd.gz
        ├── d80printer.ppd.gz
        ├── d80proprinter.ppd.gz
        ├── k80printer.ppd.gz
        ├── s8printer.ppd.gz
        ├── st80kprinter.ppd.gz
        ├── st80printer.ppd.gz
        ├── st81printer.ppd.gz
        ├── st82printer.ppd.gz
        ├── st83printer.ppd.gz
        ├── t8810printer.ppd.gz
        ├── y8printer.ppd.gz
        ├── y8proprinter.ppd.gz
        └── y80printer.ppd.gz
---
 pkgs/by-name/fl/flashlabel-yxwl/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
index ba3f85b4b3e8..b7ea73a2b5d7 100644
--- a/pkgs/by-name/fl/flashlabel-yxwl/package.nix
+++ b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
@@ -8,14 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flashlabel-yxwl";
-  version = "1.2.1";
+  version = "1.2.3";
 
-  # The source URL currently redirects through “pCloud”, a file storage service
-  # that resists direct downloads.
+  # The source URL redirects to Google Drive, which resists direct downloads.
   src = requireFile {
     name = "A4_Linux_Driver_Ver${version}.run";
     url = "https://flashlabel.net/YXWL-A4driver-linux";
-    hash = "sha256-qkc3NJ1dK0nJf+Q7xL7f1/+X0COWSWMEbH4luzaFARc=";
+    hash = "sha256-LqVQKkh6B+zGl5swknHefaB0EfHYVXXEEqDb6NUaxqc=";
   };
 
   # The driver is distributed as a self-extracting executable consisting of a
@@ -73,6 +72,14 @@ stdenv.mkDerivation rec {
         - C80Y1
         - D80
         - D80 Pro
+        - K80
+        - S8
+        - ST80
+        - ST80K
+        - ST81
+        - ST82
+        - ST83
+        - T8810
         - Y8
         - Y8 Pro
         - Y80
