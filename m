From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/n8n: fix CVE-2026-0863
Date: Tue, 20 Jan 2026 20:11:45 +0000
Message-ID: <482060.patch.f33e995caf15@nixpkgs.nixlore.dev>
In-Reply-To: <482060@nixpkgs.nixlore.dev>
References: <482060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482060/commits/f33e995caf15b839c4ac307c0e9b8eb482c18b8e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: fixed on unstable by a new major version
---
 nixos/modules/services/misc/n8n.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index 60c4e1cfd3f7..2d3f8f220b85 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -80,6 +80,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    # workaround for CVE-2026-0863
+    # https://github.com/NixOS/nixpkgs/pull/477422
+    services.n8n.environment = {
+      N8N_RUNNERS_ENABLED = "true";
+      N8N_NATIVE_PYTHON_RUNNER = "true";
+    };
+
     systemd.services.n8n = {
       description = "n8n service";
       after = [ "network.target" ];
