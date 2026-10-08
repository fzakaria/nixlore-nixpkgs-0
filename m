From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kdeconnect: enable uinput
Date: Thu, 08 Oct 2026 14:16:11 +0000
Message-ID: <571742.patch.bc4ca6f2bbee@nixpkgs.nixlore.dev>
In-Reply-To: <571742@nixpkgs.nixlore.dev>
References: <571742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571742/commits/bc4ca6f2bbee6019a7936a7720aafa535ffe7bfb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kdeconnect.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
index c1029c46b4ce..c582e756938e 100644
--- a/nixos/modules/programs/kdeconnect.nix
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -28,6 +28,8 @@
       environment.systemPackages = lib.optionals (cfg.package != null) [
         cfg.package
       ];
+      # digitizer plugin requires uinput
+      hardware.uinput.enable = lib.mkDefault true;
       networking.firewall = rec {
         allowedTCPPortRanges = [
           {
