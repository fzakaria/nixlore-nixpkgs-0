From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: Set systemd Type=notify
Date: Wed, 03 Dec 2025 20:53:34 +0000
Message-ID: <467597.patch.148c1597c6ca@nixpkgs.nixlore.dev>
In-Reply-To: <467597@nixpkgs.nixlore.dev>
References: <467597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467597/commits/148c1597c6cac85d240cfa9fba94e2604c7f7dc2
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step-ca supports sd_notify now: https://github.com/smallstep/certificates/pull/2463
---
 nixos/modules/services/security/step-ca.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 3e57180a5b28..d92900b7220b 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -94,6 +94,7 @@ in
           ConditionFileNotEmpty = ""; # override upstream
         };
         serviceConfig = {
+          Type = "notify";
           User = "step-ca";
           Group = "step-ca";
           UMask = "0077";
