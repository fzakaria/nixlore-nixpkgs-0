From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lemurs: TTYVTDisallocate to clear VT
Date: Mon, 28 Jul 2025 02:32:07 +0000
Message-ID: <428972.patch.f8929b7381d3@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972/commits/f8929b7381d3cf07257882cdee12ca927ce70241
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, when on VT1, the systemd status is still visible.
---
 nixos/modules/services/display-managers/lemurs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index bae768ab95a2..f4d418161f39 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -113,6 +113,8 @@ in
         TTYPath = "/dev/tty${toString cfg.vt}";
         TTYReset = "yes";
         TTYVHangup = "yes";
+        # Clear the console before starting
+        TTYVTDisallocate = true;
       };
       # Don't kill a user session when using nixos-rebuild
       restartIfChanged = false;
