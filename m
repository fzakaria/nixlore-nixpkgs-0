From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certbot-dns-wedos: init at 2.4
Date: Thu, 22 Jan 2026 12:42:03 +0000
Message-ID: <482667.patch.d0af4d6a943e@nixpkgs.nixlore.dev>
In-Reply-To: <482667@nixpkgs.nixlore.dev>
References: <482667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482667/commits/d0af4d6a943e16f221fb2f5e557fae7e672d4501
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../certbot-dns-wedos/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/certbot-dns-wedos/default.nix

diff --git a/pkgs/development/python-modules/certbot-dns-wedos/default.nix b/pkgs/development/python-modules/certbot-dns-wedos/default.nix
new file mode 100644
index 000000000000..a34d525163e3
--- /dev/null
+++ b/pkgs/development/python-modules/certbot-dns-wedos/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  acme,
+  certbot,
+  setuptools,
+  requests,
+  pytz,
+}:
+
+buildPythonPackage rec {
+  pname = "certbot-dns-wedos";
+  version = "2.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "certbot_dns_wedos";
+    hash = "sha256-Sle3hoBLwVPF30caCyYtt3raY5Gs9ekg0DthvHxvB4E=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certbot
+    acme
+    requests
+    pytz
+  ];
+
+  pythonImportsCheck = [ "certbot_dns_wedos" ];
+
+  meta = {
+    description = "Wedos DNS Authenticator plugin for Certbot";
+    homepage = "https://github.com/clazzor/certbot-dns-wedos";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tsandrini ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c49df86f211..76637566876c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6592,6 +6592,7 @@ with pkgs;
       certbot-dns-ovh
       certbot-dns-rfc2136
       certbot-dns-route53
+      certbot-dns-wedos
       certbot-nginx
     ]
   );
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13735ac2daf2..57c6b6d01d74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2557,6 +2557,8 @@ self: super: with self; {
 
   certbot-dns-route53 = callPackage ../development/python-modules/certbot-dns-route53 { };
 
+  certbot-dns-wedos = callPackage ../development/python-modules/certbot-dns-wedos { };
+
   certbot-nginx = callPackage ../development/python-modules/certbot-nginx { };
 
   certifi = callPackage ../development/python-modules/certifi { };
