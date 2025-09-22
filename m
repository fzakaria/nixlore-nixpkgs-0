From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/75] nixos/networking: clean up wlanListDeviceFirst expression
Date: Mon, 22 Sep 2025 23:30:45 +0000
Message-ID: <445357.patch.6521738f8454@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/6521738f8454db37868cb993b267d85fb6a7ec40
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 4b7e788bc33b..f79bc593a310 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1866,8 +1866,12 @@ in
               wlanListDeviceFirst =
                 device: interfaces:
                 if hasAttr device interfaces then
-                  mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n == device) interfaces)
-                  ++ mapAttrsToList (n: v: v // { _iName = n; }) (filterAttrs (n: _: n != device) interfaces)
+                  pipe interfaces [
+                    (mapAttrs (n: v: v // { _iName = n; }))
+                    attrsToList
+                    (partition ({ name, ... }: name == device))
+                    ({ right, wrong }: right ++ wrong)
+                  ]
                 else
                   mapAttrsToList (n: v: v // { _iName = n; }) interfaces;
 
