From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] azure-cli-extensions.webpubsub: init at 1.7.2
Date: Wed, 17 Sep 2025 16:21:00 +0000
Message-ID: <443796.patch.12b710c6b0e0@nixpkgs.nixlore.dev>
In-Reply-To: <443796@nixpkgs.nixlore.dev>
References: <443796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443796/commits/12b710c6b0e08f2c5f51008b10f0ef95aa55e0d1
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 76df01714bdb..5907768196c4 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -326,6 +326,18 @@
     propagatedBuildInputs = with python3Packages; [ opencensus ];
     meta.maintainers = [ ];
   };
+
+  webpubsub = mkAzExtension {
+    pname = "webpubsub";
+    version = "1.7.2";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/webpubsub-1.7.2-py3-none-any.whl";
+    hash = "sha256-axtA9vXM1WmzXTj7rbA6Tlrx7kpx2Z6c3NYtwUiv2UI=";
+    description = "Microsoft Azure Command-Line Tools Webpubsub Extension";
+    propagatedBuildInputs = with python3Packages; [
+      websockets
+    ];
+    meta.maintainers = with lib.maintainers; [ techknowlogick ];
+  };
 }
 // lib.optionalAttrs config.allowAliases {
   # Removed extensions
