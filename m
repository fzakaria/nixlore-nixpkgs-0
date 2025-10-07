From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nixos/gpu-screen-recorder: Use getExe instead of building paths
Date: Tue, 07 Oct 2025 17:43:53 +0000
Message-ID: <449581.patch.1f304dad7cfb@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/1f304dad7cfbe094005f47d5190e2fa4340df612
X-GitHub-Login: Sander-Mirck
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
 
