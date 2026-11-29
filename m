From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/vengi-tools: increase memory
Date: Sun, 29 Nov 2026 14:46:27 +0000
Message-ID: <595065.patch.01c7c82ae440@nixpkgs.nixlore.dev>
In-Reply-To: <595065@nixpkgs.nixlore.dev>
References: <595065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595065/commits/01c7c82ae4406b95983ee26ea7b0a4dbaac2afed
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/vengi-tools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/vengi-tools.nix b/nixos/tests/vengi-tools.nix
index 3260d5a62a28..2179449053b9 100644
--- a/nixos/tests/vengi-tools.nix
+++ b/nixos/tests/vengi-tools.nix
@@ -13,6 +13,8 @@
       ];
 
       services.xserver.enable = true;
+      # voxedit runs out of memory with the default 1 GiB
+      virtualisation.memorySize = 2048;
       environment.systemPackages = [ pkgs.vengi-tools ];
     };
 
