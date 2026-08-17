From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] octodns-providers.ovh: ignore DeprecationWarning in tests
Date: Mon, 17 Aug 2026 03:09:34 +0000
Message-ID: <553509.patch.521dd05a3d18@nixpkgs.nixlore.dev>
In-Reply-To: <553509@nixpkgs.nixlore.dev>
References: <553509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553509/commits/521dd05a3d185258399821ac4d6e948b093b3b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/providers/ovh/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/ovh/package.nix b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
index 52f0ba19023d..fa5c8d3f432c 100644
--- a/pkgs/by-name/oc/octodns/providers/ovh/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
@@ -45,6 +45,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "octodns_ovh" ];
 
   meta = {
