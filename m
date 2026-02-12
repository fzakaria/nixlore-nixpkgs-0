From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: Automatically rename server domain
Date: Thu, 12 Feb 2026 09:04:44 +0000
Message-ID: <489729.patch.45b56054bc59@nixpkgs.nixlore.dev>
In-Reply-To: <489729@nixpkgs.nixlore.dev>
References: <489729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489729/commits/45b56054bc59fe4c2c77763d06b1f09d856973b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b2ff2f909a831733b3f2802695481e666f4a663)
---
 nixos/modules/services/security/kanidm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index eff6b7be6399..fc8e9d0504dc 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -903,6 +903,7 @@ in
           StateDirectory = "kanidm";
           StateDirectoryMode = "0700";
           RuntimeDirectory = "kanidmd";
+          ExecStartPre = "${cfg.package}/bin/kanidmd domain rename -c ${serverConfigFile}";
           ExecStart = "${cfg.package}/bin/kanidmd server -c ${serverConfigFile}";
           ExecStartPost = mkIf cfg.provision.enable postStartScript;
           User = "kanidm";
