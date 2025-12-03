From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] geoserver: disable libjpeg-turbo extension because of java issues
Date: Wed, 03 Dec 2025 09:05:50 +0000
Message-ID: <467409.patch.60c783c04b09@nixpkgs.nixlore.dev>
In-Reply-To: <467409@nixpkgs.nixlore.dev>
References: <467409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467409/commits/60c783c04b09b57b819619453053bd63efd72e02
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/geoserver.nix                |  4 +++-
 pkgs/by-name/ge/geoserver/extensions.nix | 15 +++++++++------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/geoserver.nix b/nixos/tests/geoserver.nix
index 3e9416961e90..b29d6d60cd10 100644
--- a/nixos/tests/geoserver.nix
+++ b/nixos/tests/geoserver.nix
@@ -76,9 +76,11 @@ in
       _, stdout = machine.execute(f"cat {log_file}")
       print(stdout.replace("\\n", "\n"))
       assert "GDAL Native Library loaded" in stdout, "gdal"
-      assert "The turbo jpeg encoder is available for usage" in stdout, "libjpeg-turbo"
       assert "org.geotools.imageio.netcdf.utilities.NetCDFUtilities" in stdout, "netcdf"
       assert "Unable to load library 'netcdf'" not in stdout, "netcdf"
 
+      # libjpeg-turbo is disabled as of 2.28.1.
+      # assert "The turbo jpeg encoder is available for usage" in stdout, "libjpeg-turbo"
+
   '';
 }
diff --git a/pkgs/by-name/ge/geoserver/extensions.nix b/pkgs/by-name/ge/geoserver/extensions.nix
index 53f7b5ce93e4..495c3971be02 100644
--- a/pkgs/by-name/ge/geoserver/extensions.nix
+++ b/pkgs/by-name/ge/geoserver/extensions.nix
@@ -197,12 +197,15 @@ in
   #  hash = "sha256-sLUgsMXymnTuceCRLzqIAPmk4/Q3BO+A+7BLQoc3iP0="; # jp2k
   #};
 
-  libjpeg-turbo = mkGeoserverExtension {
-    name = "libjpeg-turbo";
-    version = "2.28.1"; # libjpeg-turbo
-    hash = "sha256-fn1ItYvLMfvRLpCE8rEpTpBmkk8zkN3QtBO/RN4RXfo="; # libjpeg-turbo
-    buildInputs = [ libjpeg.out ];
-  };
+  # Throws "java.lang.UnsatisfiedLinkError: 'void org.libjpegturbo.turbojpeg.TJDecompressor.init()'"
+  # as of 2.28.1.
+  # NOTE: When re-enabling this, RE-ENABLE THE CORRESPONDING TEST, TOO! (See tests/geoserver.nix)
+  #libjpeg-turbo = mkGeoserverExtension {
+  #  name = "libjpeg-turbo";
+  #  version = "2.28.1"; # libjpeg-turbo
+  #  hash = "sha256-fn1ItYvLMfvRLpCE8rEpTpBmkk8zkN3QtBO/RN4RXfo="; # libjpeg-turbo
+  #  buildInputs = [ libjpeg.out ];
+  #};
 
   mapml = mkGeoserverExtension {
     name = "mapml";
