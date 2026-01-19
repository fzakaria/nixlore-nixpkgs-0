From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] nixos/wireguard-networkd: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:14 +0000
Message-ID: <481640.patch.d7a471a2bd4d@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/d7a471a2bd4d800f9496c35eccf5bc60b8b0d945
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wireguard-networkd.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 7afcba232989..16870a170006 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -23,6 +23,7 @@ let
   inherit (lib.options) literalExpression mkOption;
   inherit (lib.strings) hasInfix replaceStrings;
   inherit (lib.trivial) flip pipe;
+  inherit (lib.meta) getExe';
 
   removeNulls = filterAttrs (_: v: v != null);
 
@@ -102,16 +103,15 @@ let
       description = "Wireguard dynamic endpoint refresh (${name})";
       after = [ "network-online.target" ];
       wants = [ "network-online.target" ];
-      path = with pkgs; [
-        iproute2
-        systemd
-      ];
       # networkd doesn't automatically refresh peer endpoints.
       # See: https://github.com/systemd/systemd/issues/9911
-      script = ''
-        touch /etc/systemd/network/40-${name}.netdev
-        networkctl reload
-      '';
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = [
+          "-${lib.getExe' pkgs.coreutils "touch"} /etc/systemd/network/40-${name}.netdev"
+          "${getExe' pkgs.systemd "networkctl"} reload"
+        ];
+      };
     };
 
   # netdev config must be a real file (not a symlink to a store file)
