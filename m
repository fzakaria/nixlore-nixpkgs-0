From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/inputplumber: install device configuration files
Date: Tue, 16 Jun 2026 23:52:03 +0000
Message-ID: <532504.patch.29ffde5188fe@nixpkgs.nixlore.dev>
In-Reply-To: <532504@nixpkgs.nixlore.dev>
References: <532504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532504/commits/29ffde5188fee2b6f3ef81f27f551df2569f6293
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/inputplumber.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
index ebefa3263961..0ba2fa1351db 100644
--- a/nixos/modules/services/hardware/inputplumber.nix
+++ b/nixos/modules/services/hardware/inputplumber.nix
@@ -17,6 +17,8 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    environment.pathsToLink = [ "/share/inputplumber" ];
+
     systemd.services.inputplumber = {
       description = "InputPlumber Service";
       wantedBy = [ "multi-user.target" ];
