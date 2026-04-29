From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/prometheus-exporters: change repo to updated fork
Date: Wed, 29 Apr 2026 02:58:38 +0000
Message-ID: <514624.patch.e968009ab411@nixpkgs.nixlore.dev>
In-Reply-To: <514624@nixpkgs.nixlore.dev>
References: <514624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514624/commits/e968009ab411506d917ba8e81ac75228201d2a4f
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-speedtest-exporter/package.nix   | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
index ab80dae916ee..844872009ef0 100644
--- a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
@@ -4,25 +4,25 @@
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule rec {
   __structuredAttrs = true;
   pname = "prometheus-speedtest-exporter";
-  version = "0.0.5-unstable-2026-04-29";
+  version = "v1.0.0";
 
   src = fetchFromGitHub {
     owner = "podocarp";
     repo = "speedtest_exporter";
-    rev = "e82be2ecb5d0cbcd5a6a21909afed6991b5d7e00";
-    hash = "sha256-7uy1rVll7YzM9WeQQKKSiI4nblIPADD6h/5z/diCH4E=";
+    rev = version;
+    hash = "sha256-n9eunZRssS13mTOeFeZ/PpfSj430DKf3ZRS10hY4Ps8=";
   };
 
-  vendorHash = "sha256-w113vWnXM4h3zckmj39Qx/oZFaH9Mq0xUSqNxopdQO0=";
+  vendorHash = "sha256-HBg44D0CUc4HYCBwGrswnrqG5o5ltA6UT8L0oWetlIc=";
 
   meta = {
     description = "Speedtest.net Exporter for the Prometheus monitoring system";
     mainProgram = "speedtest_exporter";
-    homepage = "https://github.com/danopstech/speedtest_exporter";
+    homepage = "https://github.com/podocarp/speedtest_exporter";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ podocarp ];
   };
 }
