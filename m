From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networkmanager: create the correct configured keyfile.path
Date: Tue, 09 Jun 2026 16:52:06 +0000
Message-ID: <530008.patch.9c5f40193601@nixpkgs.nixlore.dev>
In-Reply-To: <530008@nixpkgs.nixlore.dev>
References: <530008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530008/commits/9c5f40193601f46055753a931d17654a9df593ba
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index a5e95338820d..06052496d6e4 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -24,6 +24,9 @@ let
       rc-manager = if config.networking.resolvconf.enable then "resolvconf" else "unmanaged";
     };
     keyfile = {
+      # NM's compiled-in default; made explicit so the tmpfiles rule below
+      # can follow it when the user redirects the keyfile store elsewhere.
+      path = "/etc/NetworkManager/system-connections";
       unmanaged-devices = if cfg.unmanaged == [ ] then null else lib.concatStringsSep ";" cfg.unmanaged;
     };
     logging = {
@@ -602,7 +605,7 @@ in
     systemd.packages = packages;
 
     systemd.tmpfiles.settings.networkmanager = {
-      "/etc/NetworkManager/system-connections".d = {
+      ${configAttrs.keyfile.path}.d = {
         mode = "0700";
         user = "root";
         group = "root";
