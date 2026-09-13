From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dhcpcd: allow chown syscall
Date: Sun, 13 Sep 2026 07:37:52 +0000
Message-ID: <562811.patch.68599cc8e6a2@nixpkgs.nixlore.dev>
In-Reply-To: <562811@nixpkgs.nixlore.dev>
References: <562811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562811/commits/68599cc8e6a2e97b9f42b23eb6b96a037550cb51
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with v10.5.1, dhdpcd uses the chown syscall to adjust
permissions for its control socket.

See https://github.com/NetworkConfiguration/dhcpcd/pull/705 for
details.
---
 nixos/modules/services/networking/dhcpcd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 614ee08b0c31..6b8f7f4cb296 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -386,6 +386,7 @@ in
           ++ lib.optionals (!cfg.allowSetuid) [
             "~@privileged"
             "~@resources"
+            "@chown"
           ];
           SystemCallArchitectures = "native";
           UMask = "0027";
