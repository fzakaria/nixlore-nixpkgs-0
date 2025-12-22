From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: Set systemd Type=notify
Date: Mon, 22 Dec 2025 16:52:38 +0000
Message-ID: <473365.patch.bf3abc758f11@nixpkgs.nixlore.dev>
In-Reply-To: <473365@nixpkgs.nixlore.dev>
References: <473365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473365/commits/bf3abc758f11a5ed1ad6121dc030236034674599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

step-ca supports sd_notify now: https://github.com/smallstep/certificates/pull/2463

(cherry picked from commit 148c1597c6cac85d240cfa9fba94e2604c7f7dc2)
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
