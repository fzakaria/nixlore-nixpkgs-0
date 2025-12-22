From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 15:17:44 +0000
Message-ID: <473319.patch.7f6159a9ebd8@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319/commits/7f6159a9ebd872156a4c40f498c05365d69991eb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/scion/scion-dispatcher.nix  | 13 ++++++++++---
 .../tests/scion/freestanding-deployment/default.nix |  5 +++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
index f10c04ab37f5..67f82eaf7a96 100644
--- a/nixos/modules/services/networking/scion/scion-dispatcher.nix
+++ b/nixos/modules/services/networking/scion/scion-dispatcher.nix
@@ -54,9 +54,16 @@ in
     # scion programs hardcode path to dispatcher in /run/shm, and is not
     # configurable at runtime upstream plans to obsolete the dispatcher in
     # favor of an SCMP daemon, at which point this can be removed.
-    system.activationScripts.scion-dispatcher = ''
-      ln -sf /dev/shm /run/shm
-    '';
+    systemd.services.scion-dispatcher-prepare = {
+      serviceConfig = {
+        Type = "oneshot";
+      };
+      script = ''
+        ln -sf /dev/shm /run/shm
+      '';
+      wantedBy = [ config.systemd.services.scion-dispatcher.name ];
+      before = [ config.systemd.services.scion-dispatcher.name ];
+    };
 
     systemd.services.scion-dispatcher = {
       description = "SCION Dispatcher";
diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
index cd1d35203e7b..7c09c42e8f2c 100644
--- a/nixos/tests/scion/freestanding-deployment/default.nix
+++ b/nixos/tests/scion/freestanding-deployment/default.nix
@@ -138,6 +138,7 @@ in
         exit 1
       '';
     in
+    # python
     ''
       # List of AS instances
       machines = [scion01, scion02, scion03, scion04, scion05]
@@ -169,6 +170,10 @@ in
       # Wait for scion-control.service on all instances
       wait_for_unit("scion-control.service")
 
+      wait_for_unit("scion-dispatcher.service")
+      succeed("test -L /run/shm")
+      succeed('test "$(readlink --no-newline /run/shm)" = /dev/shm')
+
       # Ensure cert is valid against TRC
       succeed("scion-pki certificate verify --trc /etc/scion/certs/*.trc /etc/scion/crypto/as/*.pem >&2")
 
