From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Thu, 22 Oct 2026 22:28:40 +0000
Message-ID: <577117.c6352703448@nixpkgs.nixlore.dev>
In-Reply-To: <577117@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#issuecomment-6352703448
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i take a screenshot instead of waiting for the text to appear it seems to be there:

https://github.com/user-attachments/assets/a087ff8d-8e3e-4853-a0f0-af8b1e2d3014
```diff
diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
index ae5ff332750f..966340ad8cbb 100644
--- a/nixos/tests/keepassxc.nix
+++ b/nixos/tests/keepassxc.nix
@@ -43,7 +43,7 @@
   testScript =
     { nodes, ... }:
     let
-      aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2 &");'';
+      aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2");'';
     in
     ''
       with subtest("Ensure X starts"):
@@ -53,6 +53,7 @@
       with subtest("Can create database and entry with CLI"):
           ${aliceDo "keepassxc-cli db-create --set-key-file foo.keyfile foo.kdbx"}
           ${aliceDo "keepassxc-cli add --no-password -k foo.keyfile foo.kdbx bar"}
+          ${aliceDo "keepassxc-cli ls --no-password -k foo.keyfile foo.kdbx | grep bar"}
 
       with subtest("Ensure KeePassXC starts"):
           # start KeePassXC window
@@ -88,6 +89,7 @@
           machine.send_key("ret")
 
           # Database is unlocked (doesn't have "[Locked]" in the title anymore)
-          machine.wait_for_text("foo.kdbx - KeePassXC")
+          machine.sleep(10)
+          machine.screenshot("KeePassXCUnlocked")
     '';
 }
```
Not sure why the text doesn't match there.

But the test needs to be adjusted anyway. With the currently committed version it's quite likely that the test entry is never actually created. The reason is that because the db (as well as the db entry) creation are just sent off as background tasks there is neither a success check nor an assurance that the DB actually exists when the Entry creation is attempted.
