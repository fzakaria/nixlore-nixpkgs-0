From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Fri, 02 Oct 2026 22:09:44 +0000
Message-ID: <563416.r5397173099@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#pullrequestreview-5397173099
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry this took me to long to look at, life is a little crazy right now.)

Nice work! This is very clever use of existing infrastructure. I don't have a darwin machine to test with, so I tested it on my linux machine with the following hack:

```diff
diff --git a/nixos/lib/testing/nspawn-in-qemu.nix b/nixos/lib/testing/nspawn-in-qemu.nix
index 70dabbc8b1e2..b431dbcce23c 100644
--- a/nixos/lib/testing/nspawn-in-qemu.nix
+++ b/nixos/lib/testing/nspawn-in-qemu.nix
@@ -5,10 +5,9 @@
   ...
 }:
 let
-  runInQemu = (
+  runInQemu =
     # Could it be useful on linux without `uid-range` builders?..
-    hostPkgs.stdenv.hostPlatform.isDarwin && (config.containers != { } && config.nodes == { })
-  );
+    (config.containers != { } && config.nodes == { });
 
   wrappedTest = (import ./default.nix { inherit lib; }).runTest {
     name = config.name;
```

I was then able to run an nspawn container test (`nix-build -A nixosTests.simple-containe`), and I saw in run inside a qemu runner vm. Nice!

I'm sorry, but I have lost the thread on why this is useful, though. In order to run these tests, you need a linux builder. Why not just run the tests on that very linux builder? Is it because the Linux builder might not be as beefy? Is it because you're hoping to set up interactive running in the future and that'll be better for debugging?
