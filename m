From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] azure-cli-extensions.serial-console: init at 1.0.0b2
Date: Wed, 17 Sep 2025 16:20:59 +0000
Message-ID: <443796.patch.a40c2f48cc85@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/a40c2f48cc85f48d0030edc3c2e8327b33814f58
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index c55336fe53d5..76df01714bdb 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -279,6 +279,18 @@
     meta.maintainers = with lib.maintainers; [ obreitwi ];
   };
 
+  serial-console = mkAzExtension {
+    pname = "serial-console";
+    version = "1.0.0b2";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/serial_console-1.0.0b2-py3-none-any.whl";
+    hash = "sha256-Weu4BEdq/0dvi07682UfYL8FzAd3cKZUGVJLTzJ27JM=";
+    description = "Microsoft Azure Command-Line Tools for Serial Console Extension";
+    propagatedBuildInputs = with python3Packages; [
+      websocket-client
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
+
   ssh = mkAzExtension rec {
     pname = "ssh";
     version = "2.0.6";
