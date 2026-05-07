From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 39.3.1 -> 39.4.2
Date: Thu, 07 May 2026 12:54:49 +0000
Message-ID: <517676.patch.067da7f1bf56@nixpkgs.nixlore.dev>
In-Reply-To: <517676@nixpkgs.nixlore.dev>
References: <517676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517676/commits/067da7f1bf566eeb20ea4c7eb40ebe4189bf010f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rucio/default.nix          | 26 +++----------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 576bbb9cac06..8385c8a03ce8 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -40,13 +40,13 @@
 }:
 
 let
-  version = "39.3.1";
+  version = "39.4.2";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-MRMMPITyjpEvWuzbeM1wTsmuHIbDDbczbFulKmOeNcU=";
+    hash = "sha256-xLOSdpkBjku3AehH6n9+hT1HM5QCwr1Sh7KEQRHr7jg=";
   };
 in
 buildPythonPackage {
@@ -57,27 +57,7 @@ buildPythonPackage {
   # future-1.0.0 not supported for interpreter python3.13
   disabled = pythonAtLeast "3.13";
 
-  pythonRelaxDeps = [
-    "alembic"
-    "argcomplete"
-    "dogpile.cache"
-    "flask"
-    "geoip2"
-    "google-auth"
-    "jsonschema"
-    "oic"
-    "packaging"
-    "paramiko"
-    "prometheus_client"
-    "python-dateutil"
-    "redis"
-    "requests"
-    "rich"
-    "sqlalchemy"
-    "stomp.py"
-    "typing_extensions"
-    "urllib3"
-  ];
+  pythonRelaxDeps = true;
 
   pythonRemoveDeps = [ "boto" ];
 
