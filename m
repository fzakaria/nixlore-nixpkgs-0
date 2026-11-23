From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] shadow: move test configuration to a directory
Date: Mon, 23 Nov 2026 02:56:52 +0000
Message-ID: <591949.patch.1aba447a04bd@nixpkgs.nixlore.dev>
In-Reply-To: <591949@nixpkgs.nixlore.dev>
References: <591949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591949/commits/1aba447a04bda8649ed9151d0055793bc939e5ce
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 963c03f40c7d945fa88ae0862fef0a490e21083c)
---
 nixos/tests/all-tests.nix      |   2 +-
 nixos/tests/shadow.nix         | 180 ---------------------------------
 nixos/tests/shadow/default.nix |   4 +
 nixos/tests/shadow/login.nix   | 180 +++++++++++++++++++++++++++++++++
 4 files changed, 185 insertions(+), 181 deletions(-)
 delete mode 100644 nixos/tests/shadow.nix
 create mode 100644 nixos/tests/shadow/default.nix
 create mode 100644 nixos/tests/shadow/login.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3811aa921a09..ce908c91e53e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1522,7 +1522,7 @@ in
   sftpgo = runTest ./sftpgo.nix;
   sfxr-qt = runTest ./sfxr-qt.nix;
   sgt-puzzles = runTest ./sgt-puzzles.nix;
-  shadow = runTest ./shadow.nix;
+  shadow = import ./shadow { inherit runTest; };
   shadowsocks = handleTest ./shadowsocks { };
   shadps4 = runTest ./shadps4.nix;
   sharkey = runTest ./web-apps/sharkey.nix;
diff --git a/nixos/tests/shadow.nix b/nixos/tests/shadow.nix
deleted file mode 100644
index 17ab1a3710ae..000000000000
--- a/nixos/tests/shadow.nix
+++ /dev/null
@@ -1,180 +0,0 @@
-let
-  password1 = "foobar";
-  password2 = "helloworld";
-  password3 = "bazqux";
-  password4 = "asdf123";
-  hashed_bcrypt = "$2b$05$8xIEflrk2RxQtcVXbGIxs.Vl0x7dF1/JSv3cyX6JJt0npzkTCWvxK"; # fnord
-  hashed_yeshash = "$y$j9T$d8Z4EAf8P1SvM/aDFbxMS0$VnTXMp/Hnc7QdCBEaLTq5ZFOAFo2/PM0/xEAFuOE88."; # fnord
-  hashed_sha512crypt = "$6$ymzs8WINZ5wGwQcV$VC2S0cQiX8NVukOLymysTPn4v1zJoJp3NGyhnqyv/dAf4NWZsBWYveQcj6gEJr4ZUjRBRjM0Pj1L8TCQ8hUUp0"; # meow
-in
-{ pkgs, ... }:
-{
-  name = "shadow";
-
-  nodes.shadow =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = [ pkgs.shadow ];
-
-      users = {
-        mutableUsers = true;
-        users.emma = {
-          isNormalUser = true;
-          password = password1;
-          shell = pkgs.bash;
-        };
-        users.layla = {
-          isNormalUser = true;
-          password = password2;
-          shell = pkgs.shadow;
-        };
-        users.ash = {
-          isNormalUser = true;
-          password = password4;
-          shell = pkgs.bash;
-        };
-        users.berta = {
-          isNormalUser = true;
-          hashedPasswordFile = (pkgs.writeText "hashed_bcrypt" hashed_bcrypt).outPath;
-          shell = pkgs.bash;
-        };
-        users.yesim = {
-          isNormalUser = true;
-          hashedPassword = hashed_yeshash;
-          shell = pkgs.bash;
-        };
-        users.leo = {
-          isNormalUser = true;
-          initialHashedPassword = "!";
-          hashedPassword = hashed_sha512crypt; # should take precedence over initialHashedPassword
-          shell = pkgs.bash;
-        };
-      };
-    };
-
-  testScript = ''
-    shadow.wait_for_unit("multi-user.target")
-    shadow.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
-
-    with subtest("Normal login"):
-        shadow.send_key("alt-f2")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 2 ]")
-        shadow.wait_for_unit("getty@tty2.service")
-        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty2'")
-        shadow.wait_until_tty_matches("2", "login: ")
-        shadow.send_chars("emma\n")
-        shadow.wait_until_tty_matches("2", "login: emma")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.sleep(2)
-        shadow.send_chars("${password1}\n")
-        shadow.send_chars("whoami > /tmp/1\n")
-        shadow.wait_for_file("/tmp/1")
-        assert "emma" in shadow.succeed("cat /tmp/1")
-
-    with subtest("Switch user"):
-        shadow.send_chars("su - ash\n")
-        shadow.sleep(2)
-        shadow.send_chars("${password4}\n")
-        shadow.sleep(2)
-        shadow.send_chars("whoami > /tmp/3\n")
-        shadow.wait_for_file("/tmp/3")
-        assert "ash" in shadow.succeed("cat /tmp/3")
-
-    with subtest("Change password"):
-        shadow.send_key("alt-f3")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 3 ]")
-        shadow.wait_for_unit("getty@tty3.service")
-        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty3'")
-        shadow.wait_until_tty_matches("3", "login: ")
-        shadow.send_chars("emma\n")
-        shadow.wait_until_tty_matches("3", "login: emma")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.sleep(2)
-        shadow.send_chars("${password1}\n")
-        shadow.send_chars("passwd\n")
-        shadow.sleep(2)
-        shadow.send_chars("${password1}\n")
-        shadow.sleep(2)
-        shadow.send_chars("${password3}\n")
-        shadow.sleep(2)
-        shadow.send_chars("${password3}\n")
-        shadow.sleep(2)
-        shadow.send_key("alt-f4")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 4 ]")
-        shadow.wait_for_unit("getty@tty4.service")
-        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty4'")
-        shadow.wait_until_tty_matches("4", "login: ")
-        shadow.send_chars("emma\n")
-        shadow.wait_until_tty_matches("4", "login: emma")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.sleep(2)
-        shadow.send_chars("${password1}\n")
-        shadow.wait_until_tty_matches("4", "Login incorrect")
-        shadow.wait_until_tty_matches("4", "login:")
-        shadow.send_chars("emma\n")
-        shadow.wait_until_tty_matches("4", "login: emma")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.sleep(2)
-        shadow.send_chars("${password3}\n")
-        shadow.send_chars("whoami > /tmp/2\n")
-        shadow.wait_for_file("/tmp/2")
-        assert "emma" in shadow.succeed("cat /tmp/2")
-
-    with subtest("Groups"):
-        assert "foobar" not in shadow.succeed("groups emma")
-        shadow.succeed("groupadd foobar")
-        shadow.succeed("usermod -a -G foobar emma")
-        assert "foobar" in shadow.succeed("groups emma")
-
-    with subtest("nologin shell"):
-        shadow.send_key("alt-f5")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 5 ]")
-        shadow.wait_for_unit("getty@tty5.service")
-        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty5'")
-        shadow.wait_until_tty_matches("5", "login: ")
-        shadow.send_chars("layla\n")
-        shadow.wait_until_tty_matches("5", "login: layla")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.send_chars("${password2}\n")
-        shadow.wait_until_tty_matches("5", "login:")
-
-    with subtest("check alternate password hashes"):
-        shadow.send_key("alt-f6")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 6 ]")
-        for u in ["berta", "yesim"]:
-            shadow.wait_for_unit("getty@tty6.service")
-            shadow.wait_until_succeeds("pgrep -f 'agetty.*tty6'")
-            shadow.wait_until_tty_matches("6", "login: ")
-            shadow.send_chars(f"{u}\n")
-            shadow.wait_until_tty_matches("6", f"login: {u}")
-            shadow.wait_until_succeeds("pgrep login")
-            shadow.sleep(2)
-            shadow.send_chars("fnord\n")
-            shadow.send_chars(f"whoami > /tmp/{u}\n")
-            shadow.wait_for_file(f"/tmp/{u}")
-            print(shadow.succeed(f"cat /tmp/{u}"))
-            assert u in shadow.succeed(f"cat /tmp/{u}")
-            shadow.send_chars("logout\n")
-
-    with subtest("Ensure hashedPassword does not get overridden by initialHashedPassword"):
-        shadow.send_key("alt-f6")
-        shadow.wait_until_succeeds("[ $(fgconsole) = 6 ]")
-        shadow.wait_for_unit("getty@tty6.service")
-        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty6'")
-        shadow.wait_until_tty_matches("6", "login: ")
-        shadow.send_chars("leo\n")
-        shadow.wait_until_tty_matches("6", "login: leo")
-        shadow.wait_until_succeeds("pgrep login")
-        shadow.sleep(2)
-        shadow.send_chars("meow\n")
-        shadow.send_chars("whoami > /tmp/leo\n")
-        shadow.wait_for_file("/tmp/leo")
-        assert "leo" in shadow.succeed("cat /tmp/leo")
-        shadow.send_chars("logout\n")
-
-    with subtest("su wrapper should point to shadow by default"):
-        output = shadow.succeed("grep -aoP '/nix/store/[a-z0-9]{32}-[^\\x00]+' /run/wrappers/bin/su | head -1").strip()
-        assert "shadow" in output, \
-            f"su should come from shadow, but points to: {output}"
-  '';
-}
diff --git a/nixos/tests/shadow/default.nix b/nixos/tests/shadow/default.nix
new file mode 100644
index 000000000000..703f1119d824
--- /dev/null
+++ b/nixos/tests/shadow/default.nix
@@ -0,0 +1,4 @@
+{ runTest }:
+{
+  login = runTest ./login.nix;
+}
diff --git a/nixos/tests/shadow/login.nix b/nixos/tests/shadow/login.nix
new file mode 100644
index 000000000000..17ab1a3710ae
--- /dev/null
+++ b/nixos/tests/shadow/login.nix
@@ -0,0 +1,180 @@
+let
+  password1 = "foobar";
+  password2 = "helloworld";
+  password3 = "bazqux";
+  password4 = "asdf123";
+  hashed_bcrypt = "$2b$05$8xIEflrk2RxQtcVXbGIxs.Vl0x7dF1/JSv3cyX6JJt0npzkTCWvxK"; # fnord
+  hashed_yeshash = "$y$j9T$d8Z4EAf8P1SvM/aDFbxMS0$VnTXMp/Hnc7QdCBEaLTq5ZFOAFo2/PM0/xEAFuOE88."; # fnord
+  hashed_sha512crypt = "$6$ymzs8WINZ5wGwQcV$VC2S0cQiX8NVukOLymysTPn4v1zJoJp3NGyhnqyv/dAf4NWZsBWYveQcj6gEJr4ZUjRBRjM0Pj1L8TCQ8hUUp0"; # meow
+in
+{ pkgs, ... }:
+{
+  name = "shadow";
+
+  nodes.shadow =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.shadow ];
+
+      users = {
+        mutableUsers = true;
+        users.emma = {
+          isNormalUser = true;
+          password = password1;
+          shell = pkgs.bash;
+        };
+        users.layla = {
+          isNormalUser = true;
+          password = password2;
+          shell = pkgs.shadow;
+        };
+        users.ash = {
+          isNormalUser = true;
+          password = password4;
+          shell = pkgs.bash;
+        };
+        users.berta = {
+          isNormalUser = true;
+          hashedPasswordFile = (pkgs.writeText "hashed_bcrypt" hashed_bcrypt).outPath;
+          shell = pkgs.bash;
+        };
+        users.yesim = {
+          isNormalUser = true;
+          hashedPassword = hashed_yeshash;
+          shell = pkgs.bash;
+        };
+        users.leo = {
+          isNormalUser = true;
+          initialHashedPassword = "!";
+          hashedPassword = hashed_sha512crypt; # should take precedence over initialHashedPassword
+          shell = pkgs.bash;
+        };
+      };
+    };
+
+  testScript = ''
+    shadow.wait_for_unit("multi-user.target")
+    shadow.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
+
+    with subtest("Normal login"):
+        shadow.send_key("alt-f2")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 2 ]")
+        shadow.wait_for_unit("getty@tty2.service")
+        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty2'")
+        shadow.wait_until_tty_matches("2", "login: ")
+        shadow.send_chars("emma\n")
+        shadow.wait_until_tty_matches("2", "login: emma")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.sleep(2)
+        shadow.send_chars("${password1}\n")
+        shadow.send_chars("whoami > /tmp/1\n")
+        shadow.wait_for_file("/tmp/1")
+        assert "emma" in shadow.succeed("cat /tmp/1")
+
+    with subtest("Switch user"):
+        shadow.send_chars("su - ash\n")
+        shadow.sleep(2)
+        shadow.send_chars("${password4}\n")
+        shadow.sleep(2)
+        shadow.send_chars("whoami > /tmp/3\n")
+        shadow.wait_for_file("/tmp/3")
+        assert "ash" in shadow.succeed("cat /tmp/3")
+
+    with subtest("Change password"):
+        shadow.send_key("alt-f3")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 3 ]")
+        shadow.wait_for_unit("getty@tty3.service")
+        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty3'")
+        shadow.wait_until_tty_matches("3", "login: ")
+        shadow.send_chars("emma\n")
+        shadow.wait_until_tty_matches("3", "login: emma")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.sleep(2)
+        shadow.send_chars("${password1}\n")
+        shadow.send_chars("passwd\n")
+        shadow.sleep(2)
+        shadow.send_chars("${password1}\n")
+        shadow.sleep(2)
+        shadow.send_chars("${password3}\n")
+        shadow.sleep(2)
+        shadow.send_chars("${password3}\n")
+        shadow.sleep(2)
+        shadow.send_key("alt-f4")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 4 ]")
+        shadow.wait_for_unit("getty@tty4.service")
+        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty4'")
+        shadow.wait_until_tty_matches("4", "login: ")
+        shadow.send_chars("emma\n")
+        shadow.wait_until_tty_matches("4", "login: emma")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.sleep(2)
+        shadow.send_chars("${password1}\n")
+        shadow.wait_until_tty_matches("4", "Login incorrect")
+        shadow.wait_until_tty_matches("4", "login:")
+        shadow.send_chars("emma\n")
+        shadow.wait_until_tty_matches("4", "login: emma")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.sleep(2)
+        shadow.send_chars("${password3}\n")
+        shadow.send_chars("whoami > /tmp/2\n")
+        shadow.wait_for_file("/tmp/2")
+        assert "emma" in shadow.succeed("cat /tmp/2")
+
+    with subtest("Groups"):
+        assert "foobar" not in shadow.succeed("groups emma")
+        shadow.succeed("groupadd foobar")
+        shadow.succeed("usermod -a -G foobar emma")
+        assert "foobar" in shadow.succeed("groups emma")
+
+    with subtest("nologin shell"):
+        shadow.send_key("alt-f5")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 5 ]")
+        shadow.wait_for_unit("getty@tty5.service")
+        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty5'")
+        shadow.wait_until_tty_matches("5", "login: ")
+        shadow.send_chars("layla\n")
+        shadow.wait_until_tty_matches("5", "login: layla")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.send_chars("${password2}\n")
+        shadow.wait_until_tty_matches("5", "login:")
+
+    with subtest("check alternate password hashes"):
+        shadow.send_key("alt-f6")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 6 ]")
+        for u in ["berta", "yesim"]:
+            shadow.wait_for_unit("getty@tty6.service")
+            shadow.wait_until_succeeds("pgrep -f 'agetty.*tty6'")
+            shadow.wait_until_tty_matches("6", "login: ")
+            shadow.send_chars(f"{u}\n")
+            shadow.wait_until_tty_matches("6", f"login: {u}")
+            shadow.wait_until_succeeds("pgrep login")
+            shadow.sleep(2)
+            shadow.send_chars("fnord\n")
+            shadow.send_chars(f"whoami > /tmp/{u}\n")
+            shadow.wait_for_file(f"/tmp/{u}")
+            print(shadow.succeed(f"cat /tmp/{u}"))
+            assert u in shadow.succeed(f"cat /tmp/{u}")
+            shadow.send_chars("logout\n")
+
+    with subtest("Ensure hashedPassword does not get overridden by initialHashedPassword"):
+        shadow.send_key("alt-f6")
+        shadow.wait_until_succeeds("[ $(fgconsole) = 6 ]")
+        shadow.wait_for_unit("getty@tty6.service")
+        shadow.wait_until_succeeds("pgrep -f 'agetty.*tty6'")
+        shadow.wait_until_tty_matches("6", "login: ")
+        shadow.send_chars("leo\n")
+        shadow.wait_until_tty_matches("6", "login: leo")
+        shadow.wait_until_succeeds("pgrep login")
+        shadow.sleep(2)
+        shadow.send_chars("meow\n")
+        shadow.send_chars("whoami > /tmp/leo\n")
+        shadow.wait_for_file("/tmp/leo")
+        assert "leo" in shadow.succeed("cat /tmp/leo")
+        shadow.send_chars("logout\n")
+
+    with subtest("su wrapper should point to shadow by default"):
+        output = shadow.succeed("grep -aoP '/nix/store/[a-z0-9]{32}-[^\\x00]+' /run/wrappers/bin/su | head -1").strip()
+        assert "shadow" in output, \
+            f"su should come from shadow, but points to: {output}"
+  '';
+}
