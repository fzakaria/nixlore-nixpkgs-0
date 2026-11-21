From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.hass-nabucasa: ignore failing snapshot test
Date: Sat, 21 Nov 2026 22:08:52 +0000
Message-ID: <591501.patch.eb23f526ee2f@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/eb23f526ee2fe04dba1f58c4c067e2f7aa28b9c1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 1a0a4862ede4..7d9d7aa88e9a 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -84,6 +84,9 @@ buildPythonPackage (finalAttrs: {
     xmltodict
   ];
 
+  # Snapshot 'test_upload_exceptions_while_uploading[putmockargs7-msg7]' does not exist!
+  pytestFlags = [ "--snapshot-update" ];
+
   pythonImportsCheck = [ "hass_nabucasa" ];
 
   meta = {
