From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] azure-cli-extensions.redisenterprise: 1.3.0 -> 1.4.0
Date: Mon, 23 Feb 2026 14:05:58 +0000
Message-ID: <493336.patch.5c197cd94309@nixpkgs.nixlore.dev>
In-Reply-To: <493336@nixpkgs.nixlore.dev>
References: <493336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493336/commits/5c197cd94309d923484244bd5c228aee2e371d75
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index cd6362a9ffa8..d3dfb5f538f1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -280,6 +280,18 @@
     meta.maintainers = with lib.maintainers; [ obreitwi ];
   };
 
+  redisenterprise = mkAzExtension rec {
+    pname = "redisenterprise";
+    version = "1.4.0";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/redisenterprise-${version}-py3-none-any.whl";
+    hash = "sha256-vMKLLC/q39SZ2MbqxmcjUiylr01D1olaLujQ1LbFqak=";
+    description = "Microsoft Azure Command-Line Tools RedisEnterprise Extension";
+    propagatedBuildInputs = with python3Packages; [
+      redis
+      pyjwt
+    ];
+  };
+
   serial-console = mkAzExtension {
     pname = "serial-console";
     version = "1.0.0b2";
