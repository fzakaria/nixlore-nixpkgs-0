From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slugid: drop
Date: Fri, 04 Sep 2026 08:03:39 +0000
Message-ID: <559782.patch.3bb247efa0c8@nixpkgs.nixlore.dev>
In-Reply-To: <559782@nixpkgs.nixlore.dev>
References: <559782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559782/commits/3bb247efa0c8bf475b29de3ef855557080bf84a9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream deprecated and archived it: https://github.com/taskcluster/slugid.py
---
 .../python-modules/slugid/default.nix         | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/slugid/default.nix

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
deleted file mode 100644
index fac01324dfba..000000000000
--- a/pkgs/development/python-modules/slugid/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "slugid";
-  version = "2.0.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "taskcluster";
-    repo = "slugid.py";
-    rev = "v${version}";
-    sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
-  };
-
-  doCheck = false; # has no tests
-
-  pythonImportsCheck = [ "slugid" ];
-
-  meta = {
-    description = "URL-safe base64 UUID encoder for generating 22 character slugs";
-    homepage = "https://github.com/taskcluster/slugid.py";
-    license = lib.licenses.mpl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 158bc6f23967..ea79aaa544a0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -693,6 +693,7 @@ mapAliases {
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
+  slugid = throw "'slugid' has been removed as it was deprecated upstream."; # Added 2026-09-04
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b55259ee5e43..b9a51984d6f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19118,8 +19118,6 @@ self: super: with self; {
 
   slpp = callPackage ../development/python-modules/slpp { };
 
-  slugid = callPackage ../development/python-modules/slugid { };
-
   sly = callPackage ../development/python-modules/sly { };
 
   smart-meter-texas = callPackage ../development/python-modules/smart-meter-texas { };
