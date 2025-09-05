From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] improve mock hardware systemdunit deps
Date: Fri, 05 Sep 2025 15:45:39 +0000
Message-ID: <440454.patch.1d431ca5ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/1d431ca5ed7b608896468df359c601a09be5a4b4
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ax25.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/ax25.nix b/nixos/tests/ax25.nix
index 33af75d926a5..9f20778d7e05 100644
--- a/nixos/tests/ax25.nix
+++ b/nixos/tests/ax25.nix
@@ -39,12 +39,12 @@ let
     systemd.services.ax25-mock-hardware = {
       description = "mock AX.25 TNC and Radio";
       wantedBy = [ "default.target" ];
-      before = [
+      requiredBy = [
         "ax25-kissattach-${port}.service"
         "axlisten.service"
         "mheard.service"
       ];
-      after = [ "network.target" ];
+      requires = [ "network.target" ];
       serviceConfig = {
         Type = "exec";
         ExecStart = "${pkgs.socat}/bin/socat -d -d tcp:192.168.1.1:${toString socatPort} pty,link=${tty},b${toString baud},raw";
@@ -63,7 +63,7 @@ in
           description = "mock radio ether";
           wantedBy = [ "default.target" ];
           requires = [ "network.target" ];
-          before = [ "ax25-mock-hardware.service" ];
+          requiredBy = [ "ax25-mock-hardware.service" ];
           # broken needs access to "ss" or "netstat"
           path = [ pkgs.iproute2 ];
           serviceConfig = {
