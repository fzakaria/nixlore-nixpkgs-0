From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certbot-nginx: init at 4.0.0
Date: Sat, 02 Aug 2025 13:46:16 +0000
Message-ID: <430379.patch.bcecce6372ea@nixpkgs.nixlore.dev>
In-Reply-To: <430379@nixpkgs.nixlore.dev>
References: <430379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430379/commits/bcecce6372ea64d5b5a1653225ebde12b582f5ac
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot-nginx/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/certbot-nginx/default.nix

diff --git a/pkgs/development/python-modules/certbot-nginx/default.nix b/pkgs/development/python-modules/certbot-nginx/default.nix
new file mode 100644
index 000000000000..9d9a5735657d
--- /dev/null
+++ b/pkgs/development/python-modules/certbot-nginx/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  acme,
+  certbot,
+  pyparsing,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "certbot-nginx";
+  pyproject = true;
+
+  inherit (certbot) src version;
+  disabled = pythonOlder "3.9";
+
+  sourceRoot = "${src.name}/certbot-nginx";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    acme
+    certbot
+    pyparsing
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlags = [
+    "-pno:cacheprovider"
+  ];
+
+  meta = certbot.meta // {
+    description = "Nginx plugin for Certbot";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..92064b5a648e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7799,6 +7799,7 @@ with pkgs;
       certbot-dns-ovh
       certbot-dns-rfc2136
       certbot-dns-route53
+      certbot-nginx
     ]
   );
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e159aab5557c..214a50095d0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2396,6 +2396,8 @@ self: super: with self; {
 
   certbot-dns-route53 = callPackage ../development/python-modules/certbot-dns-route53 { };
 
+  certbot-nginx = callPackage ../development/python-modules/certbot-nginx { };
+
   certifi = callPackage ../development/python-modules/certifi { };
 
   certipy = callPackage ../development/python-modules/certipy { };
