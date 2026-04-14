From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-tuwunel: remove restriction on setting both address and unix_socket_path
Date: Tue, 14 Apr 2026 15:47:27 +0000
Message-ID: <510007.patch.6b1773cc4f11@nixpkgs.nixlore.dev>
In-Reply-To: <510007@nixpkgs.nixlore.dev>
References: <510007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510007/commits/6b1773cc4f11965af3dc163b748041feb06ef9df
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/tuwunel.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
index 1c760c6293cb..6296fd6cb6cf 100644
--- a/nixos/modules/services/matrix/tuwunel.nix
+++ b/nixos/modules/services/matrix/tuwunel.nix
@@ -81,7 +81,6 @@ in
             description = ''
               Addresses (IPv4 or IPv6) to listen on for connections by the reverse proxy/tls terminator.
               If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
-              Must be `null` if `unix_socket_path` is set.
             '';
           };
           global.port = lib.mkOption {
@@ -167,14 +166,6 @@ in
 
   config = lib.mkIf cfg.enable {
     assertions = [
-      {
-        assertion = !(cfg.settings ? global.unix_socket_path) || !(cfg.settings ? global.address);
-        message = ''
-          In `services.matrix-tuwunel.settings.global`, `unix_socket_path` and `address` cannot be set at the
-          same time.
-          Leave one of the two options unset or explicitly set them to `null`.
-        '';
-      }
       {
         assertion = cfg.user != defaultUser -> config ? users.users.${cfg.user};
         message = "If `services.matrix-tuwunel.user` is changed, the configured user must already exist.";
