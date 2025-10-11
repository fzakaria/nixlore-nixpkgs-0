From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tenstorrent: add tt-system-tools
Date: Sat, 11 Oct 2025 03:41:09 +0000
Message-ID: <450888.patch.ab3e01f1676f@nixpkgs.nixlore.dev>
In-Reply-To: <450888@nixpkgs.nixlore.dev>
References: <450888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450888/commits/ab3e01f1676f25e133556d98fd2bdaf8abb842cd
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tenstorrent.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
index 0faee3a232a3..2b9bac7b6afe 100644
--- a/nixos/modules/hardware/tenstorrent.nix
+++ b/nixos/modules/hardware/tenstorrent.nix
@@ -23,8 +23,11 @@ in
       tt-kmd
     ];
 
+    environment.systemPackages = with pkgs; [
+      tt-system-tools
+    ];
+
     # TODO: add tt-smi to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444714 is merged
-    # TODO: add tt-system-tools to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444748 is merged
   };
 
   meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
