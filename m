From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.logrotate
Date: Mon, 13 Jul 2026 11:09:29 +0000
Message-ID: <540342.c4957305135@nixpkgs.nixlore.dev>
In-Reply-To: <540342@nixpkgs.nixlore.dev>
References: <540342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540342#issuecomment-4957305135
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to wait on that event

Will this work?

```patch
diff --git a/nixos/tests/logrotate.nix b/nixos/tests/logrotate.nix
index 1e9cdfd45614..898e09ce59c6 100644
--- a/nixos/tests/logrotate.nix
+++ b/nixos/tests/logrotate.nix
@@ -90,6 +90,7 @@ in
 
   testScript = ''
     with subtest("whether logrotate works"):
+        defaultMachine.wait_until_succeeds("grep -q '^1$' /sys/class/rtc/*/hctosys")
         # we must rotate once first to create logrotate stamp
         defaultMachine.succeed("systemctl start logrotate.service")
         # we need to wait for console text once here to
```

I'm unable to reproduce the test failure locally, with or without the patch applied. So I'm not really sure.

See https://github.com/torvalds/linux/blob/8cd9520d35a6c38db6567e97dd93b1f11f185dc6/drivers/rtc/sysfs.c#L107-L108
