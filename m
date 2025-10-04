From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gpu-screen-recorder: Use getExe instead of building paths
Date: Sat, 04 Oct 2025 10:17:17 +0000
Message-ID: <448499.patch.d64cf5018488@nixpkgs.nixlore.dev>
In-Reply-To: <448499@nixpkgs.nixlore.dev>
References: <448499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448499/commits/d64cf501848833a047e006183df676ac27dbb2d8
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 5a9401943dfe..3b54d5d2ec08 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -32,7 +32,7 @@ in
       owner = "root";
       group = "root";
       capabilities = "cap_sys_admin+ep";
-      source = "${package}/bin/gsr-kms-server";
+      source = lib.getExe' package "gsr-kms-server";
     };
   };
 
