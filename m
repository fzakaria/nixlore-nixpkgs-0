From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.upnpclient: add nix-update-script
Date: Tue, 02 Jun 2026 13:10:25 +0000
Message-ID: <527131.patch.de6a0edcbc34@nixpkgs.nixlore.dev>
In-Reply-To: <527131@nixpkgs.nixlore.dev>
References: <527131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527131/commits/de6a0edcbc34e246284279c1c4b09e3095b8c11a
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/upnpclient/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/upnpclient/default.nix b/pkgs/development/python-modules/upnpclient/default.nix
index abfc739ee2b8..b90690e550ec 100644
--- a/pkgs/development/python-modules/upnpclient/default.nix
+++ b/pkgs/development/python-modules/upnpclient/default.nix
@@ -7,6 +7,7 @@
   python-dateutil,
   lxml,
   ifaddr,
+  nix-update-script,
   pytestCheckHook,
   pytest-cov-stub,
 }:
@@ -39,6 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "upnpclient" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python 3 library for accessing UPnP devices";
     homepage = "https://github.com/flyte/upnpclient";
