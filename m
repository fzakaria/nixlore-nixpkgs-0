From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/renovate: fixes for recent forgejo updates
Date: Wed, 01 Oct 2025 06:18:04 +0000
Message-ID: <447647.patch.a7d284263a5a@nixpkgs.nixlore.dev>
In-Reply-To: <447647@nixpkgs.nixlore.dev>
References: <447647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447647/commits/a7d284263a5a29a8967179a12061e3ecb5614f3f
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/renovate.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/renovate.nix b/nixos/tests/renovate.nix
index 94974b00fd07..c02e5d9d3df0 100644
--- a/nixos/tests/renovate.nix
+++ b/nixos/tests/renovate.nix
@@ -12,7 +12,7 @@
       services.renovate = {
         enable = true;
         settings = {
-          platform = "gitea";
+          platform = "forgejo";
           endpoint = "http://localhost:3000";
           autodiscover = true;
           gitAuthor = "Renovate <renovate@example.com>";
@@ -34,24 +34,24 @@
     };
 
   testScript = ''
-    def gitea(command):
-      return machine.succeed(f"cd /var/lib/forgejo && sudo --user=forgejo GITEA_WORK_DIR=/var/lib/forgejo GITEA_CUSTOM=/var/lib/forgejo/custom gitea {command}")
+    def forgejo(command):
+      return machine.succeed(f"cd /var/lib/forgejo && sudo --user=forgejo FORGEJO_WORK_DIR=/var/lib/forgejo FORGEJO_CUSTOM=/var/lib/forgejo/custom forgejo {command}")
 
     machine.wait_for_unit("forgejo.service")
     machine.wait_for_open_port(3000)
 
     machine.systemctl("stop forgejo.service")
 
-    gitea("admin user create --username meow --email meow@example.com --password meow")
+    forgejo("admin user create --username meow --email meow@example.com --password meow")
 
     machine.systemctl("start forgejo.service")
     machine.wait_for_unit("forgejo.service")
     machine.wait_for_open_port(3000)
 
-    accessToken = gitea("admin user generate-access-token --raw --username meow --scopes all | tr -d '\n'")
+    accessToken = forgejo("admin user generate-access-token --raw --username meow --scopes all | tr -d '\n'")
 
     machine.succeed(f"tea login add --name default --user meow --token '{accessToken}' --password meow --url http://localhost:3000")
-    machine.succeed("tea repo create --name kitty --init")
+    machine.succeed("tea repo create --login default --name kitty --init")
     machine.succeed("git config --global user.name Meow")
     machine.succeed("git config --global user.email meow@example.com")
     machine.succeed(f"git clone http://meow:{accessToken}@localhost:3000/meow/kitty.git /tmp/kitty")
@@ -63,8 +63,8 @@
     machine.succeed(f"echo '{accessToken}' > /etc/renovate-token")
     machine.systemctl("start --wait renovate.service")
 
-    machine.succeed("tea pulls list --repo meow/kitty | grep 'Configure Renovate'")
-    machine.succeed("tea pulls merge --repo meow/kitty 1")
+    machine.succeed("tea pulls list --login default --repo meow/kitty | grep 'Configure Renovate'")
+    machine.succeed("tea pulls merge --login default --repo meow/kitty 1")
 
     machine.systemctl("start --wait renovate.service")
   '';
