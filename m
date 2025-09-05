From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncps: Add support for the --prometheus-enabled flag
Date: Fri, 05 Sep 2025 07:20:38 +0000
Message-ID: <440346.patch.258e3e3bac90@nixpkgs.nixlore.dev>
In-Reply-To: <440346@nixpkgs.nixlore.dev>
References: <440346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440346/commits/258e3e3bac906d93799657ada84b1fc83464eacc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0817f37f23f077e53fe14bc5589bdeb00e558ab)
---
 nixos/modules/services/networking/ncps.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index d29a24445ae7..77d1a77c4889 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -27,6 +27,9 @@ let
         cfg.openTelemetry.grpcURL != null
       ) "--otel-grpc-url='${cfg.openTelemetry.grpcURL}'")
     ))
+    ++ (lib.optionals cfg.prometheus.enable [
+      "--prometheus-enabled"
+    ])
   );
 
   serveFlags = lib.concatStringsSep " " (
@@ -76,6 +79,8 @@ in
         };
       };
 
+      prometheus.enable = lib.mkEnableOption "Enable Prometheus metrics endpoint at /metrics";
+
       logLevel = lib.mkOption {
         type = lib.types.enum logLevels;
         default = "info";
