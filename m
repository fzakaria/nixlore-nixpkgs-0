From: "ulucs" <ulucs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-gc: prevent race conditions during garbage cleaning
Date: Mon, 11 May 2026 19:51:51 +0000
Message-ID: <519138.patch.a1bed7fe1f47@nixpkgs.nixlore.dev>
In-Reply-To: <519138@nixpkgs.nixlore.dev>
References: <519138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519138/commits/a1bed7fe1f47463f12442cbbd8d5cf6c87f453f7
X-GitHub-Login: ulucs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-gc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index a2aad33b310d..7894fbeb9f12 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -90,6 +90,8 @@ in
       startAt = lib.optionals cfg.automatic cfg.dates;
       # do not start and delay when switching
       restartIfChanged = false;
+      # run garbage collection through nix-daemon to prevent deletion race conditions
+      environment.NIX_REMOTE = "daemon";
     };
 
     systemd.timers.nix-gc = lib.mkIf cfg.automatic {
