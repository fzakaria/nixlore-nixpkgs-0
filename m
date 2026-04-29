From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/prometheus-exporters: fix missing port for speedtest exporter
Date: Wed, 29 Apr 2026 02:58:37 +0000
Message-ID: <514624.patch.aa2961d365aa@nixpkgs.nixlore.dev>
In-Reply-To: <514624@nixpkgs.nixlore.dev>
References: <514624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514624/commits/aa2961d365aa4fd71e57a3d4251857970cfd9cfa
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/speedtest.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
index da6497293776..143cda300096 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/speedtest.nix
@@ -15,6 +15,8 @@ let
     ;
 in
 {
+  port = 9798;
+
   extraOpts = {
     serverID = mkOption {
       type = types.int;
