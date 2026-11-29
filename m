From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blocky: add CacheDirectory to service config
Date: Sun, 29 Nov 2026 05:45:38 +0000
Message-ID: <594897.patch.e55734fd4580@nixpkgs.nixlore.dev>
In-Reply-To: <594897@nixpkgs.nixlore.dev>
References: <594897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594897/commits/e55734fd45805ebdf5eaa05b347649b0c12d0aba
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/blocky.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/blocky.nix b/nixos/modules/services/networking/blocky.nix
index 5bbc17139641..75d8f5ac2568 100644
--- a/nixos/modules/services/networking/blocky.nix
+++ b/nixos/modules/services/networking/blocky.nix
@@ -46,6 +46,7 @@ in
       ];
       serviceConfig = {
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CacheDirectory = "blocky";
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
         DynamicUser = true;
         ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
