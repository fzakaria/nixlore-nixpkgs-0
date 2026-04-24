From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Fri, 24 Apr 2026 09:58:24 +0000
Message-ID: <513042.patch.192343cd24bd@nixpkgs.nixlore.dev>
In-Reply-To: <513042@nixpkgs.nixlore.dev>
References: <513042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513042/commits/192343cd24bdd5edb86a9a7df81c037ad04753b1
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index cc69137a6345..85b47e1b62ce 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -156,7 +156,9 @@ in
 
     # tty1 is special: logind does not spawn autovt@tty1, it expects a static
     # pull-in via getty.target. With getty@ suppressed, we must replace it.
-    systemd.services."kmsconvt@tty1".wantedBy = [ "getty.target" ];
+    systemd.services."getty.target".wants = lib.mkIf (!config.services.displayManager.enable) [
+      "kmsconvt@tty1.service"
+    ];
 
     systemd.suppressedSystemUnits = [ "getty@.service" ];
 
