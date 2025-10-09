From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] nixos/x2goserver: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:49 +0000
Message-ID: <450232.patch.8e5039dab7b0@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/8e5039dab7b05a5fc9577e5a836437debfe8e36d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/x2goserver.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index b5b5b4607b8a..55517b6861a7 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -180,12 +180,14 @@ in
         User = "x2go";
         Group = "x2go";
         RuntimeDirectory = "x2go";
-        StateDirectory = "x2go";
+        StateDirectory = [
+          "x2go"
+          "x2go/conf"
+        ];
       };
       preStart = ''
         if [ ! -e /var/lib/x2go/setup_ran ]
         then
-          mkdir -p /var/lib/x2go/conf
           cp -r ${cfg.package}/etc/x2go/* /var/lib/x2go/conf/
           ln -sf ${x2goServerConf} /var/lib/x2go/conf/x2goserver.conf
           ln -sf ${x2goAgentOptions} /var/lib/x2go/conf/x2goagent.options
