From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/varnish: set LimitMEMLOCK systemd service process property to `infinity`
Date: Tue, 28 Apr 2026 20:49:52 +0000
Message-ID: <514547.patch.2f669bf82adb@nixpkgs.nixlore.dev>
In-Reply-To: <514547@nixpkgs.nixlore.dev>
References: <514547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514547/commits/2f669bf82adb807560ec89dc8438cf4bfcf93acb
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/varnish/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
index 3d6a41498a70..282e129f4623 100644
--- a/nixos/modules/services/web-servers/varnish/default.nix
+++ b/nixos/modules/services/web-servers/varnish/default.nix
@@ -211,6 +211,7 @@ in
         AmbientCapabilities = "cap_net_bind_service";
         NoNewPrivileges = true;
         LimitNOFILE = 131072;
+        LimitMEMLOCK = "infinity";
       };
     };
 
