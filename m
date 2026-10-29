From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/gpu-screen-recorder: add the upstream systemd user unit
Date: Thu, 29 Oct 2026 00:51:16 +0000
Message-ID: <580322.patch.05eb5e881435@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322/commits/05eb5e88143574b4382e913f092c12fedce3426a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 0ef8c135792e..860423548b27 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -53,6 +53,8 @@ in
     (lib.mkIf cfg.enable {
       environment.systemPackages = [ package ];
 
+      systemd.packages = [ package ];
+
       security.wrappers."gsr-kms-server" = {
         owner = "root";
         group = "root";
