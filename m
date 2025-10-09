From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/consul: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:53 +0000
Message-ID: <450232.patch.60c279930713@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/60c279930713c3cbb1bf8e54c497664856ba985e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index f20f20a87fe9..781430412551 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -211,6 +211,8 @@ in
             User = if cfg.dropPrivileges then "consul" else null;
             Restart = "on-failure";
             TimeoutStartSec = "infinity";
+            StateDirectory = [ (baseNameOf dataDir) ];
+            StateDirectoryMode = "0700";
           }
           // (lib.optionalAttrs (cfg.leaveOnStop) {
             ExecStop = "${lib.getExe cfg.package} leave";
@@ -232,9 +234,6 @@ in
                   "";
             in
             ''
-              mkdir -m 0700 -p ${dataDir}
-              chown -R consul ${dataDir}
-
               # Determine interface addresses
               getAddrOnce () {
                 ip ${family} addr show dev "$1" scope global \
