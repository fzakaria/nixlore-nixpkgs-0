From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/vaultwarden: fix web ui test, disable cli tests as they require internet now
Date: Tue, 24 Feb 2026 19:03:45 +0000
Message-ID: <493751.patch.1cac78d1b868@nixpkgs.nixlore.dev>
In-Reply-To: <493751@nixpkgs.nixlore.dev>
References: <493751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493751/commits/1cac78d1b868b1ecf47d1ccdce82440441d48230
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b6a5bcc79226435bf59d02bbf04bafe700aca8f9)
---
 nixos/tests/vaultwarden.nix | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 18115d8a2259..329ee3fdf963 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -30,6 +30,7 @@ let
               libraries = [ pkgs.python3Packages.selenium ];
               flakeIgnore = [ "E501" ];
             }
+            # python
             ''
 
               from selenium.webdriver.common.by import By
@@ -80,6 +81,13 @@ let
 
               wait.until_not(EC.title_contains("Set a strong password"))
 
+              wait.until_not(EC.title_contains("Join organization"))
+
+              # NOTE: When testing this locally, the extensions must not be installed, otherwise this screen does not appear
+              click_when_unobstructed((By.XPATH, "//button[contains(., 'Add it later')]"))
+
+              click_when_unobstructed((By.XPATH, "//a[contains(., 'Skip to web app')]"))
+
               click_when_unobstructed((By.XPATH, "//button[contains(., 'New item')]"))
 
               driver.find_element(By.XPATH, '//input[@formcontrolname="name"]').send_keys(
@@ -205,7 +213,7 @@ let
             testScript
           else
             ''
-              import json
+              # import json
 
               start_all()
               server.wait_for_unit("vaultwarden.service")
@@ -222,18 +230,20 @@ let
               with subtest("use the web interface to sign up, log in, and save a password"):
                   server.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner")
 
-              with subtest("log in with the cli"):
-                  key = client.succeed(
-                      "bw --nointeraction --raw login ${userEmail} ${userPassword}"
-                  ).strip()
+              # Upstreams sees offline usage as a new feature...
+              # https://github.com/bitwarden/clients/issues/18110
+              # with subtest("log in with the cli"):
+              #     key = client.succeed(
+              #         "bw --nointeraction --raw login ${userEmail} ${userPassword}"
+              #     ).strip()
 
-              with subtest("sync with the cli"):
-                  client.succeed(f"bw --nointeraction --raw --session {key} sync -f")
+              # with subtest("sync with the cli"):
+              #     client.succeed(f"bw --nointeraction --raw --session {key} sync -f")
 
-              with subtest("get the password with the cli"):
-                  output = json.loads(client.succeed(f"bw --nointeraction --raw --session {key} list items"))
+              # with subtest("get the password with the cli"):
+              #     output = json.loads(client.succeed(f"bw --nointeraction --raw --session {key} list items"))
 
-                  assert output[0]['login']['password'] == "${storedPassword}"
+              #     assert output[0]['login']['password'] == "${storedPassword}"
             '';
       }
     );
