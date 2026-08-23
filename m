From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/toxvpn: run as non-root
Date: Sun, 23 Aug 2026 21:52:04 +0000
Message-ID: <555867.patch.40ea8c349699@nixpkgs.nixlore.dev>
In-Reply-To: <555867@nixpkgs.nixlore.dev>
References: <555867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555867/commits/40ea8c34969914bddbfe6a66e9b92c5de89fae5d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/toxvpn.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/toxvpn.nix b/nixos/modules/services/networking/toxvpn.nix
index 4688e410cee4..79eb601b40ac 100644
--- a/nixos/modules/services/networking/toxvpn.nix
+++ b/nixos/modules/services/networking/toxvpn.nix
@@ -59,6 +59,11 @@ with lib;
         KillMode = "process";
         Restart = "on-success";
         Type = "notify";
+        User = "toxvpn";
+        Group = "toxvpn";
+        # Creates a tun device, which needs CAP_NET_ADMIN.
+        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
       };
 
       restartIfChanged = false; # Likely to be used for remote admin
