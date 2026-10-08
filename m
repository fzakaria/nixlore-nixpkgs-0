From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.hass-nabucasa: disable failing test
Date: Thu, 08 Oct 2026 18:09:27 +0000
Message-ID: <571813.patch.b2ff712d90b8@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/b2ff712d90b849c9d4fcba52b64f34718b42a096
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting of the snapshotted stuff changed.
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index c4bb88c3c594..9cdb5a41c542 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -83,6 +83,11 @@ buildPythonPackage (finalAttrs: {
     xmltodict
   ];
 
+  disabledTests = [
+    # snapshot formatting changed
+    "test_subscribe_and_publish"
+  ];
+
   pythonImportsCheck = [ "hass_nabucasa" ];
 
   meta = {
