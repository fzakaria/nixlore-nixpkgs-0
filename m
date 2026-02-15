From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/envfs: enabling envfs causes systemd boot failure if impermanence is also enabled
Date: Sun, 15 Feb 2026 17:34:15 +0000
Message-ID: <462556.c3904883286@nixpkgs.nixlore.dev>
In-Reply-To: <462556@nixpkgs.nixlore.dev>
References: <462556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462556#issuecomment-3904883286
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is reproducible by simply enabling systemd initrd in the NixOS test

```diff
diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index 6e8ee7e55aea..01bb068be186 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -12,7 +12,11 @@ let
 in
 {
   name = "envfs";
-  nodes.machine.services.envfs.enable = true;
+  nodes.machine = {
+    boot.initrd.systemd.enable = true;
+    virtualisation.graphics = false; # To see the final message
+    services.envfs.enable = true;
+  };
 
   testScript = ''
     start_all()
```

Resulting in:

```
vm-test-run-envfs> machine # [!!!!!!] Refusing to run in unsupported envi…ment where /usr/ is not populated.
vm-test-run-envfs> machine # [    5.385576] systemd[1]: Freezing execution.
```
