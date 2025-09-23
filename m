From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: generate resolv.conf when resolved is disabled
Date: Tue, 23 Sep 2025 11:03:06 +0000
Message-ID: <445510.patch.8af44d85e435@nixpkgs.nixlore.dev>
In-Reply-To: <445510@nixpkgs.nixlore.dev>
References: <445510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445510/commits/8af44d85e435d05081d938252851055d8fab4f16
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index c71147c4f72a..882c1143d958 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -224,6 +224,10 @@ in
         multi on
       '';
 
+      "resolv.conf".text = lib.optionalString (cfg.useNetworkd && !config.services.resolved) ''
+        ${lib.concatStringsSep "\n" (map (ns: "nameserver ${ns}") cfg.nameservers)}
+      '';
+
     }
     // lib.optionalAttrs (pkgs.stdenv.hostPlatform.libc == "glibc") {
       # /etc/rpc: RPC program numbers.
