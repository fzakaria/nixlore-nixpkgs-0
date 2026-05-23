From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clash-verge: add StateDirectory for clash-verge-service
Date: Sat, 23 May 2026 04:50:24 +0000
Message-ID: <523235.patch.3fd7307e917a@nixpkgs.nixlore.dev>
In-Reply-To: <523235@nixpkgs.nixlore.dev>
References: <523235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523235/commits/3fd7307e917a3a98a7a40d6b9c3c03656eb20ddd
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProtectSystem=strict makes /var read-only, so the persistent state
fallback path needs a StateDirectory to be writable.

https://github.com/clash-verge-rev/clash-verge-service-ipc/blame/21e661fa141e5ad3c705ee4cdb86efff8df6f769/src/core/paths.rs#L94
---
 nixos/modules/programs/clash-verge.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
index 0128bf6e79ed..b54643679279 100644
--- a/nixos/modules/programs/clash-verge.nix
+++ b/nixos/modules/programs/clash-verge.nix
@@ -81,6 +81,7 @@
           LockPersonality = true;
           RestrictRealtime = true;
           RuntimeDirectory = "clash-verge-rev";
+          StateDirectory = "clash-verge-service";
           ProtectClock = true;
           MemoryDenyWriteExecute = true;
           RestrictSUIDSGID = true;
