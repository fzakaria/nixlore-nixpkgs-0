From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glance: restart service on failure
Date: Thu, 16 Oct 2025 18:04:07 +0000
Message-ID: <452669.patch.98c30482edf2@nixpkgs.nixlore.dev>
In-Reply-To: <452669@nixpkgs.nixlore.dev>
References: <452669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452669/commits/98c30482edf25907d8617d306446e251fc779fc0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glance.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index bfa5670650dd..5541158d3310 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -208,6 +208,7 @@ in
             ${secretReplacements}
           '';
         ExecStart = "${getExe cfg.package} --config ${mergedSettingsFile}";
+        Restart = "on-failure";
         WorkingDirectory = "/var/lib/glance";
         EnvironmentFile = cfg.environmentFile;
         StateDirectory = "glance";
