From: "Perttu Nurmi" <perttu.nurmi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel-hub: update dataDir option default to match it's type
Date: Fri, 25 Sep 2026 16:48:06 +0000
Message-ID: <566908.patch.88806a8f984c@nixpkgs.nixlore.dev>
In-Reply-To: <566908@nixpkgs.nixlore.dev>
References: <566908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566908/commits/88806a8f984c2011a44f55ed987e73f60ea4ed8d
X-GitHub-Login: perttunurmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default option for dataDir is a string even though it is expected to be of type absolute path
---
 nixos/modules/services/monitoring/beszel-hub.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
index 88bfddd255df..ef86f99c1bc2 100644
--- a/nixos/modules/services/monitoring/beszel-hub.nix
+++ b/nixos/modules/services/monitoring/beszel-hub.nix
@@ -33,7 +33,7 @@ in
 
     dataDir = lib.mkOption {
       type = lib.types.path;
-      default = "/var/lib/beszel-hub";
+      default = /var/lib/beszel-hub;
       description = "Data directory of beszel-hub.";
     };
 
