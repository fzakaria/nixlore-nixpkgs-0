From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 22 Jul 2026 22:04:08 +0000
Message-ID: <501943.c5052094073@nixpkgs.nixlore.dev>
In-Reply-To: <501943@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#issuecomment-5052094073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/nixos/tests/firefox-syncserver.nix b/nixos/tests/firefox-syncserver.nix
index 89110928d1e9..2e03d8cd8f9b 100644
--- a/nixos/tests/firefox-syncserver.nix
+++ b/nixos/tests/firefox-syncserver.nix
@@ -9,7 +9,7 @@ let
       {
         name = "firefox-syncserver-${name}";
 
-        nodes.machine =
+        containers.machine =
           { pkgs, ... }:
           lib.mkMerge [
             {
@@ -43,7 +43,7 @@ let
         testScript = ''
           machine.wait_for_unit("multi-user.target")
           machine.wait_until_succeeds("systemctl is-active firefox-syncserver.service", timeout=120)
-          machine.wait_until_succeeds("curl -s http://127.0.0.1:5000/__heartbeat__ | jq -e '.database == \"Ok\" and .status == \"OK\"'")
+          machine.wait_until_succeeds("curl -s http://127.0.0.1:5000/__heartbeat__ | jq -e '.database == \"Ok\" and .status == \"Ok\"'")
         '';
       }
     );
```

nspawn container tests and the test fix
