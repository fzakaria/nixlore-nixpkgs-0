From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] zellij: add assertion to help to correctly use the service
Date: Thu, 25 Sep 2025 18:34:01 +0000
Message-ID: <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
In-Reply-To: <446117@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117/commits/cf216f1fa5c63346ea256e957f4e3353d5c5a9e2
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zellij.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
index 5197e5c1ccbe..078599fa2c2d 100644
--- a/nixos/modules/services/misc/zellij.nix
+++ b/nixos/modules/services/misc/zellij.nix
@@ -87,6 +87,12 @@ in
         assertion = cfg.web.ip != "127.0.0.1" -> (cfg.web.certificate != null && cfg.web.key != null);
         message = "Cannot bind to non-loopback IP: 0.0.0.0 without an SSL certificate, please set `services.zellij.web.certificate` and `services.zellij.web.key`. See https://github.com/zellij-org/zellij/issues/4347#issuecomment-3160010870";
       }
+      {
+        assertion =
+          (cfg.web.certificate == null && cfg.web.key == null)
+          || (cfg.web.certificate != null && cfg.web.key != null);
+        message = "`services.zellij.web.certificate` and `services.zellij.web.key` must be both null or both filled.";
+      }
     ];
 
     programs.bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
