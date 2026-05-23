From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_jitterentropy-rngd:_fix_systemd_service_to_allo?= =?utf-8?q?w_mlock_and_restict_ml=E2=80=A6?=
Date: Sat, 23 May 2026 19:00:41 +0000
Message-ID: <523359.c4526270250@nixpkgs.nixlore.dev>
In-Reply-To: <523359@nixpkgs.nixlore.dev>
References: <523359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523359#issuecomment-4526270250
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add an option to the jitterentropy-rngd module in order to make the memory lock limit configurable?

Something like this (untested):

```diff
diff --git a/nixos/modules/services/security/jitterentropy-rngd.nix b/nixos/modules/services/security/jitterentropy-rngd.nix
index ebf9b5ed8f76..23784d49b68d 100644
--- a/nixos/modules/services/security/jitterentropy-rngd.nix
+++ b/nixos/modules/services/security/jitterentropy-rngd.nix
@@ -31,6 +31,11 @@ in
       default = false;
       description = "Enable verbose log messages";
     };
+    memlockLimit = lib.mkOption {
+      type = lib.types.string;
+      default = "2M";
+      description = "Set limit for lockable memory with mlock";
+    };
   };

   config =
@@ -56,6 +61,12 @@ in
           # use service from package with our configured args
           "${cfg.package}/bin/jitterentropy-rngd ${args}"
         ];
+        LimitMEMLOCK = [
+          # clear old setting from built-in service file
+          ""
+          # use service from package with our configured limit
+          "${cfg.memlockLimit}"
+        ];
       };
     };
```

As they lockable memory is determined by the L1 cache size, 2MB may be too low on some large servers.
