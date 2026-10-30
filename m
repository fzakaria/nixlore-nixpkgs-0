From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] python3Packages.python-mistralclient: 6.2.0 -> 6.3.0
Date: Fri, 30 Oct 2026 11:21:30 +0000
Message-ID: <580938.patch.d74b7eb4ea3e@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/d74b7eb4ea3e25bdf5a15b3bef622a530370e760
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-mistralclient/compare/6.2.0...6.3.0
---
 .../python-modules/python-mistralclient/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/python-mistralclient/default.nix b/pkgs/development/python-modules/python-mistralclient/default.nix
index 5c5bb8d9baff..7bf8481059ab 100644
--- a/pkgs/development/python-modules/python-mistralclient/default.nix
+++ b/pkgs/development/python-modules/python-mistralclient/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   cliff,
   fetchFromGitHub,
-  fetchpatch,
   keystoneauth1,
   openstackdocstheme,
   openstacksdk,
@@ -27,24 +26,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-mistralclient";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-mistralclient";
     tag = finalAttrs.version;
-    hash = "sha256-FNfee7d8gTcsTdv7lxqDbniUiKQvUXHRSkAlNOCn/k4=";
+    hash = "sha256-Ohotgzzjs2N2U41re2dsK5FZ21uuPpBmiu86DPS9uYw=";
   };
 
-  patches = [
-    # Fix unit test failure caused by osprofiler 4.4.0
-    (fetchpatch {
-      url = "https://github.com/openstack/python-mistralclient/commit/4cee2bb25a4d15e7dd1802f3e7e75520177446db.patch";
-      hash = "sha256-H8JSvPFcHZJsnIWpV0WPvkqyvmg8SBbpsUzqcZeFBwA=";
-    })
-  ];
-
   # Manually set version since pbr wants to get it from git (not in a tarball)
   env.PBR_VERSION = finalAttrs.version;
 
