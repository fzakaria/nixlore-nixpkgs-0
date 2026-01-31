From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gpu-screen-recorder: Add package to environment.systemPackages
Date: Sat, 31 Jan 2026 23:46:49 +0000
Message-ID: <485772.patch.b1e2309ef84e@nixpkgs.nixlore.dev>
In-Reply-To: <485772@nixpkgs.nixlore.dev>
References: <485772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485772/commits/b1e2309ef84ea0bb7f90ca35eb5aa366592b0144
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 3b54d5d2ec08..21ecabdc7dfa 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -28,6 +28,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
     security.wrappers."gsr-kms-server" = {
       owner = "root";
       group = "root";
