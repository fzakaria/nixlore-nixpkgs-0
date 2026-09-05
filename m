From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xrdp: enable FUSE for drive redirection
Date: Sat, 05 Sep 2026 11:33:54 +0000
Message-ID: <560188.patch.d5699a0f454f@nixpkgs.nixlore.dev>
In-Reply-To: <560188@nixpkgs.nixlore.dev>
References: <560188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560188/commits/d5699a0f454f7961de1580081527ed1734137871
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6 Astra)
---
 nixos/modules/services/networking/xrdp.nix | 2 ++
 nixos/tests/xrdp.nix                       | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index 8938293fee28..0ce0038b7d1a 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -149,6 +149,8 @@ in
 
     (mkIf cfg.enable {
 
+      programs.fuse.enable = true;
+
       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
       # xrdp can run X11 program even if "services.xserver.enable = false"
diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
index 13f66bf03665..12c82e1d8350 100644
--- a/nixos/tests/xrdp.nix
+++ b/nixos/tests/xrdp.nix
@@ -45,14 +45,16 @@
 
       client.execute("xterm >&2 &")
       client.sleep(1)
-      client.send_chars("xfreerdp /cert-tofu /w:640 /h:480 /v:127.0.0.1 /u:${user.name} /p:${user.password}\n")
+      client.send_chars("xfreerdp /cert:tofu /w:640 /h:480 /v:127.0.0.1 /u:${user.name} /p:${user.password}\n")
       client.sleep(5)
       client.screenshot("localrdp")
 
+      client.succeed("mkdir -p /tmp/shared", "echo hello > /tmp/shared/marker")
       client.execute("xterm >&2 &")
       client.sleep(1)
-      client.send_chars("xfreerdp /cert-tofu /w:640 /h:480 /v:server /u:${user.name} /p:${user.password}\n")
+      client.send_chars("xfreerdp /cert:tofu /w:640 /h:480 /v:server /u:${user.name} /p:${user.password} /drive:shared,/tmp/shared\n")
       client.sleep(5)
       client.screenshot("remoterdp")
+      server.wait_until_succeeds("runuser -u ${user.name} -- grep -Fx hello ${user.home}/thinclient_drives/shared/marker")
     '';
 }
