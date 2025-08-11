From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: Make sure network is fully configured before starting
Date: Mon, 11 Aug 2025 16:47:24 +0000
Message-ID: <432867.patch.e76806bffd4d@nixpkgs.nixlore.dev>
In-Reply-To: <432867@nixpkgs.nixlore.dev>
References: <432867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432867/commits/e76806bffd4d3701a7126e18105f8a080bb8d756
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Systemd networkd is used and SSHd is configured to bind to specific
IP addresses, SSHd fails to start since it depends on network.target and
that has very little meaning during the start-up. That only ensures that
the network stack is set up but it doesn't have any requirements on the
configuration of the network interfaces. This issue doesn't occur when
`network.interfaces` is used for the network configuration, or when SSHd
is configured to bind to all addresses.

However, in order to ensure that the network interfaces are fully
configured before SSHd is started, let it depend on
network-online.target instead.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/ssh/sshd.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 76198d6337c8..806d3bc917c8 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -730,10 +730,13 @@ in
       services."sshd@" = {
         description = "SSH per-connection Daemon";
         after = [
-          "network.target"
+          "network-online.target"
+          "sshd-keygen.service"
+        ];
+        wants = [
+          "network-online.target"
           "sshd-keygen.service"
         ];
-        wants = [ "sshd-keygen.service" ];
         stopIfChanged = false;
         path = [ cfg.package ];
         environment.LD_LIBRARY_PATH = nssModulesPath;
@@ -755,10 +758,13 @@ in
         description = "SSH Daemon";
         wantedBy = [ "multi-user.target" ];
         after = [
-          "network.target"
+          "network-online.target"
+          "sshd-keygen.service"
+        ];
+        wants = [
+          "network-online.target"
           "sshd-keygen.service"
         ];
-        wants = [ "sshd-keygen.service" ];
         stopIfChanged = false;
         path = [ cfg.package ];
         environment.LD_LIBRARY_PATH = nssModulesPath;
