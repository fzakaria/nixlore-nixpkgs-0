From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntpd: automagically use pool instead of server
Date: Sun, 12 Oct 2025 10:37:13 +0000
Message-ID: <451296.patch.7d531bc8655a@nixpkgs.nixlore.dev>
In-Reply-To: <451296@nixpkgs.nixlore.dev>
References: <451296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451296/commits/7d531bc8655aa1466f33f611022cd8de862a41f5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same heuristic has been used for ntpd-rs
---
 nixos/modules/services/networking/ntp/ntpd.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 071512056bf6..71c98e4cecf9 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -23,7 +23,11 @@ let
     restrict 127.0.0.1
     restrict -6 ::1
 
-    ${toString (map (server: "server " + server + " iburst\n") cfg.servers)}
+    ${toString (
+      map (
+        server: "${if lib.strings.hasInfix "pool" server then "pool" else "server"} " + server + " iburst\n"
+      ) cfg.servers
+    )}
 
     ${cfg.extraConfig}
   '';
