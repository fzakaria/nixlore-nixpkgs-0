From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/network-interfaces-scripted: start network-addresses-lo at boot
Date: Tue, 10 Nov 2026 17:16:52 +0000
Message-ID: <586264.patch.577515605122@nixpkgs.nixlore.dev>
In-Reply-To: <586264@nixpkgs.nixlore.dev>
References: <586264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586264/commits/5775156051222936f65eb431cc6c56a59776fd46
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-addresses-lo.service is only wanted by the device unit of lo,
which systemd never creates, so addresses on lo were never applied.
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 7b96e1efc025..4cda801f5a85 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -194,7 +194,8 @@ let
         #
         # Unless in a container, the job is not made part of network.target, so
         # if an interface is not found (e.g. a USB interface not plugged in) it
-        # will not hang the boot sequence.
+        # will not hang the boot sequence. The exception is lo, which is always
+        # present but has no device unit, so nothing else would start the job.
         #
         # If the interface is the default gateway, the job will also set the
         # default gateway and delay network-online.target.
@@ -238,7 +239,7 @@ let
 
             wantedBy =
               deviceDependency i.name
-              ++ optional config.boot.isContainer "network.target"
+              ++ optional (config.boot.isContainer || i.name == "lo") "network.target"
               ++ optional (isDefaultGateway4 || isDefaultGateway6) "network-online.target";
             bindsTo = deviceDependency i.name;
             partOf = [ "networking-scripted.target" ];
