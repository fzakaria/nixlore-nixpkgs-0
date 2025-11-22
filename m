From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx-sso: fix '/run' mode
Date: Sat, 22 Nov 2025 22:40:09 +0000
Message-ID: <464126.patch.1ec792c5c2fc@nixpkgs.nixlore.dev>
In-Reply-To: <464126@nixpkgs.nixlore.dev>
References: <464126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464126/commits/1ec792c5c2fcfba24afdb16c564ac8e2566d7779
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/nginx-sso.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index 437eb0c62796..f6e3b5deef1d 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -65,6 +65,7 @@ in
         StateDirectory = "nginx-sso";
         WorkingDirectory = "/var/lib/nginx-sso";
         RuntimeDirectory = "nginx-sso";
+        RuntimeDirectoryMode = "0700"; # Contains secrets
         ExecStart = ''
           ${lib.getExe cfg.package} \
             --config ${configPath} \
