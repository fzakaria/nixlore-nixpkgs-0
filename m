From: "skelettor" <skelettor@skcloud.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlinkhub: 0.7.5 -> 0.8.8
Date: Mon, 15 Jun 2026 13:14:59 +0000
Message-ID: <531956.patch.05e54eea8fd7@nixpkgs.nixlore.dev>
In-Reply-To: <531956@nixpkgs.nixlore.dev>
References: <531956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531956/commits/05e54eea8fd756d4858195bb3b278e7e2c865a58
X-GitHub-Login: skelettor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index b377af8d1585..5dadb9a47d07 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -2,6 +2,8 @@
   buildGoModule,
   lib,
   fetchFromGitHub,
+  pkg-config,
+  pipewire,
   udev,
   nix-update-script,
   versionCheckHook,
@@ -9,23 +11,33 @@
 
 buildGoModule rec {
   pname = "openlinkhub";
-  version = "0.7.5";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = version;
-    hash = "sha256-Jq31ZcJtl0ZmjNsMOiTTt2eZIIYn2DRVPE4Q5FTx6OM=";
+    hash = "sha256-uYuhmvdHNVs19egakwDOvIJ2IEAeZEAV6qgMYEl+Ie4=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-xpIaQzl2jrWRIUe/1woODKLlwxQrdlCLkIk0qmWs7m0=";
+  vendorHash = "sha256-/itomxsbTDT7ML52bpUfDZIBZ/Rh/zx4Blg+PP7m7gE=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
 
   buildInputs = [
     udev
+    pipewire
   ];
 
+  env = {
+    CGO_ENABLED = "1";
+    CGO_CFLAGS_ALLOW = "-fno-strict-overflow";
+  };
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
