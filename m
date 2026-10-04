From: "Max Eliseev" <mxseev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kener: actually use environmentFile option
Date: Sun, 04 Oct 2026 00:09:08 +0000
Message-ID: <570000.patch.4da0155ddbf9@nixpkgs.nixlore.dev>
In-Reply-To: <570000@nixpkgs.nixlore.dev>
References: <570000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570000/commits/4da0155ddbf933fe3d5d1b6cddad3548e04cde19
X-GitHub-Login: mxseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/kener.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
index fcd8480b7b8f..47a057dae812 100644
--- a/nixos/modules/services/monitoring/kener.nix
+++ b/nixos/modules/services/monitoring/kener.nix
@@ -115,6 +115,7 @@ in
         StateDirectoryMode = "750";
         DynamicUser = true;
         ExecStart = "${cfg.package}/bin/kener-server";
+        EnvironmentFile = cfg.environmentFile;
         Restart = "on-failure";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
