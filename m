From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] azure-cli-extensions.k8s-extension: 1.6.7 -> 1.7.0
Date: Tue, 14 Oct 2025 10:10:17 +0000
Message-ID: <451919.patch.0a257683c41e@nixpkgs.nixlore.dev>
In-Reply-To: <451919@nixpkgs.nixlore.dev>
References: <451919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451919/commits/0a257683c41e595217fa872d3180482194d21807
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.json |  7 -------
 pkgs/by-name/az/azure-cli/extensions-manual.nix     | 13 +++++++++++++
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.json b/pkgs/by-name/az/azure-cli/extensions-generated.json
index 33dd43e8e680..0944d497f7b6 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.json
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.json
@@ -594,13 +594,6 @@
     "hash": "sha256-d/Yzd3mdYssQDJO9kSTZKHC2hY4OleQ1XQf1pLDfax0=",
     "description": "Microsoft Azure Command-Line Tools IpGroup Extension"
   },
-  "k8s-extension": {
-    "pname": "k8s-extension",
-    "version": "1.6.7",
-    "url": "https://azcliprod.blob.core.windows.net/cli-extensions/k8s_extension-1.6.7-py3-none-any.whl",
-    "hash": "sha256-TU2bAc44Zpd//GyziclX7V8BU1cExK/SduKLV++FxqE=",
-    "description": "Microsoft Azure Command-Line Tools K8s-extension Extension"
-  },
   "k8s-runtime": {
     "pname": "k8s-runtime",
     "version": "2.0.0",
diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index df054ae04796..eb04c37998ef 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -95,6 +95,19 @@
     meta.maintainers = with lib.maintainers; [ giggio ];
   };
 
+  k8s-extension = mkAzExtension rec {
+    pname = "k8s-extension";
+    version = "1.7.0";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/k8s_extension-${version}-py3-none-any.whl";
+    hash = "sha256-gyQxHfsXd+V6w2jMBNiYpE1MrqFeHei9RlsVhXgOjW8=";
+    description = "Microsoft Azure Command-Line Tools K8s-extension Extension";
+    propagatedBuildInputs = with python3Packages; [
+      kubernetes
+      oras
+    ];
+    meta.maintainers = [ ];
+  };
+
   rdbms-connect = mkAzExtension rec {
     pname = "rdbms-connect";
     version = "1.0.7";
