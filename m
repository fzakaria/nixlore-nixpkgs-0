From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] azure-cli-extensions.alias: init at 0.5.2
Date: Wed, 17 Sep 2025 16:20:49 +0000
Message-ID: <443796.patch.4e18703b2f36@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/4e18703b2f36229f23c96587d8e6f16d14b16ce0
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 96221b54b7f9..5911e50101f0 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -40,6 +40,18 @@
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
+  alias = mkAzExtension rec {
+    pname = "alias";
+    version = "0.5.2";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/alias-${version}-py2.py3-none-any.whl";
+    hash = "sha256-BfgtdQJueA0nvTShvlf07A9CVQDYq07n6S/uB7lE2jM=";
+    description = "Support for command aliases";
+    propagatedBuildInputs = with python3Packages; [
+      jinja2
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   application-insights = mkAzExtension rec {
     pname = "application-insights";
     version = "2.0.0b1";
