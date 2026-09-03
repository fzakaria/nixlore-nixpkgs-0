From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/tests/rosec: copy config before login
Date: Thu, 03 Sep 2026 10:55:00 +0000
Message-ID: <559492.patch.ba7bb39b719b@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/ba7bb39b719b0cf1b8f4b04e8c040699775bb9da
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pam_rosec helper D-Bus-activates rosecd during login with a bounded
retry, so rosecd must find config.toml at startup. Otherwise it loads
defaults (no providers) and 'secret-tool store' fails with 'no
write-capable provider available', racing the hot-reload watcher. This
behaviour landed in rosec 0.0.29 (30f243c); with the test as written,
0.0.28 was the last version that passed.
---
 nixos/tests/rosec.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/rosec.nix b/nixos/tests/rosec.nix
index d1c844c053f6..929933072deb 100644
--- a/nixos/tests/rosec.nix
+++ b/nixos/tests/rosec.nix
@@ -54,6 +54,8 @@ in
     in
     ''
       machine.wait_until_tty_matches("1", "login: ")
+      machine.succeed("su - alice -c 'mkdir -p ~/.config/rosec ~/.local/share/rosec/providers'")
+      machine.succeed("su - alice -c 'cp ${config-path} ~/.config/rosec/config.toml'")
       machine.send_chars("alice\n")
       machine.wait_until_tty_matches("1", "login: alice")
       machine.wait_until_succeeds("pgrep login")
@@ -61,8 +63,6 @@ in
       machine.send_chars("${user.password}\n")
       machine.wait_until_succeeds("pgrep -u alice bash")
 
-      machine.succeed("su - alice -c 'mkdir -p ~/.config/rosec ~/.local/share/rosec/providers'")
-      machine.succeed("su - alice -c 'cp ${config-path} ~/.config/rosec/config.toml'")
       machine.succeed("su - alice -c 'systemctl --user import-environment SSH_ASKPASS SSH_ASKPASS_REQUIRE'")
 
       with subtest("D-Bus activation starts rosecd and registers portal"):
