From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/step-ca: use lib.getExe
Date: Mon, 27 Oct 2025 20:53:49 +0000
Message-ID: <456295.patch.7f0c4d144619@nixpkgs.nixlore.dev>
In-Reply-To: <456295@nixpkgs.nixlore.dev>
References: <456295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456295/commits/7f0c4d1446190c43e4beab3a54d0d4f3385a64c8
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index d7ed2acf7664..c0153967ce1c 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -108,7 +108,7 @@ in
 
           ExecStart = [
             "" # override upstream
-            "${cfg.package}/bin/step-ca /etc/smallstep/ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
+            "${lib.getExe cfg.package} /etc/smallstep/ca.json --password-file \${CREDENTIALS_DIRECTORY}/intermediate_password"
           ];
 
           # ProtectProc = "invisible"; # not supported by upstream yet
