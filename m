From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.netbox-qrcode: cleanup, fix on python>=3.14
Date: Tue, 14 Apr 2026 21:03:55 +0000
Message-ID: <510097.patch.2b2b623d5cc9@nixpkgs.nixlore.dev>
In-Reply-To: <510097@nixpkgs.nixlore.dev>
References: <510097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510097/commits/2b2b623d5cc9c5aa7fdfc90d295cf8a476590746
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netbox-qrcode/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
index f213ebf55fee..1b68bb95ccd8 100644
--- a/pkgs/development/python-modules/netbox-qrcode/default.nix
+++ b/pkgs/development/python-modules/netbox-qrcode/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   pillow,
   qrcode,
+  psycopg,
 
   # nativeCheckInputs
   django,
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
     django
     netaddr
     netbox
+    psycopg # not specified in pyproject.toml, but required at import time
   ];
 
   preFixup = ''
