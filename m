From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/inputplumber: add dbus service
Date: Tue, 18 Nov 2025 22:16:26 +0000
Message-ID: <463014.patch.1cd8001c60a3@nixpkgs.nixlore.dev>
In-Reply-To: <463014@nixpkgs.nixlore.dev>
References: <463014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463014/commits/1cd8001c60a30b7b49e4386a248b2c95daedd625
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/inputplumber.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
index ebefa3263961..f22d067d76f6 100644
--- a/nixos/modules/services/hardware/inputplumber.nix
+++ b/nixos/modules/services/hardware/inputplumber.nix
@@ -17,6 +17,8 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    services.dbus.packages = [ cfg.package ];
+
     systemd.services.inputplumber = {
       description = "InputPlumber Service";
       wantedBy = [ "multi-user.target" ];
