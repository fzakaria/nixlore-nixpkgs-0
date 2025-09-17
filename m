From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] azure-cli-extensions.connectedk8s: init at 1.9.3
Date: Wed, 17 Sep 2025 16:20:56 +0000
Message-ID: <443796.patch.9a6753d4210a@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/9a6753d4210a1844389620fd8f87ad2a2bedce01
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 322ad2cb34c1..567b3239d05d 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -194,6 +194,22 @@
     };
   };
 
+  connectedk8s = mkAzExtension rec {
+    pname = "connectedk8s";
+    version = "1.9.3";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/connectedk8s-${version}-py2.py3-none-any.whl";
+    hash = "sha256-4OuN92PXzIWgOWhWu/S4ofQ4AbITH6XSG1soUOljY+8=";
+    description = "Microsoft Azure Command-Line Tools Connectedk8s Extension";
+    propagatedBuildInputs = with python3Packages; [
+      azure-graphrbac
+      azure-mgmt-hybridcompute
+      kubernetes
+      pycryptodome
+      pyyaml
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   containerapp = mkAzExtension rec {
     pname = "containerapp";
     version = "1.2.0b4";
