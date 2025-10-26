From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/networking: clean up wlanListDeviceFirst expression
Date: Sun, 26 Oct 2025 11:13:11 +0000
Message-ID: <455794.patch.a0ed138ecbc7@nixpkgs.nixlore.dev>
In-Reply-To: <455794@nixpkgs.nixlore.dev>
References: <455794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455794/commits/a0ed138ecbc7a68cdcfec387d7c867867e632b90
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a88eb8b0ca64..6d0bcfff21f8 100644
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
 
