From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: set HOME to allow eg: chromadb to download embedding models
Date: Sat, 29 Aug 2026 15:33:17 +0000
Message-ID: <557729.patch.6ea6d6993b9d@nixpkgs.nixlore.dev>
In-Reply-To: <557729@nixpkgs.nixlore.dev>
References: <557729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557729/commits/6ea6d6993b9d03583581fa25b676f496c45e9f85
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 827229bc3da9..bc7f756851f3 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -91,13 +91,14 @@ in
       environment = {
         STATIC_DIR = "${cfg.stateDir}/static";
         DATA_DIR = "${cfg.stateDir}/data";
+        HOME = cfg.stateDir;
         HF_HOME = "${cfg.stateDir}/hf_home";
         SENTENCE_TRANSFORMERS_HOME = "${cfg.stateDir}/transformers_home";
         WEBUI_URL = "http://localhost:${toString cfg.port}";
       }
       // cfg.environment;
 
-      # backwards compatability migration
+      # backwards compatibility migration
       preStart = ''
         if [ -d "${cfg.stateDir}/data" ] && [ -n "$(ls -A "${cfg.stateDir}/data" 2>/dev/null)" ]; then
           exit 0
