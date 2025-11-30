From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: fix whisper-cpp FFmpeg format conversions
Date: Sun, 30 Nov 2025 17:12:42 +0000
Message-ID: <466621.patch.2f9011df5c5c@nixpkgs.nixlore.dev>
In-Reply-To: <466621@nixpkgs.nixlore.dev>
References: <466621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466621/commits/2f9011df5c5cd415254b702d8076de1e1ddb418f
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/llama-swap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index 34303868bbd2..8dea5fa80e5e 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -112,6 +112,7 @@ in
         ProtectProc = "invisible";
         ProtectHostname = true;
         ProcSubset = "pid";
+        WorkingDirectory = "/tmp";
       };
     };
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
