From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nebula: test IPv6 connectivity
Date: Mon, 08 Dec 2025 17:10:31 +0000
Message-ID: <468305.c3628094113@nixpkgs.nixlore.dev>
In-Reply-To: <468305@nixpkgs.nixlore.dev>
References: <468305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468305#issuecomment-3628094113
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR short-circuiting successful ping checks makes this significantly faster and would make adding IPv6 checks cheaper.

I did some further testing on the test speed. When I execute the test from `master` locally it takes around 340 seconds. Notably, each machine is lazy-initialized, and we have several `ping -c3` and `ping -c10` commands when the connectivity in question almost certainly doesn't take 3 or 10 seconds to be established. Adding the following after the lighthouse is set up parallelizes the boot time of the four non-lighthouse nodes:

```
+      # Start all the machines to be set up
+      allowAny.start()
+      allowFromLighthouse.start()
+      allowToLighthouse.start()
+      disabled.start()
```

For the pings, we can replace the `machine.succeed(ping...)` assertions with the following helper that short-circuits the ping once a ping succeeds:

```
+      def ping_check(machine, dest, timeout=3):
+          machine.succeed(f"until ping -c1 -W1 {dest}; do :; done", timeout=timeout)
```

This will send a single ping repeatedly until one succeeds, then exit. The use of `timeout` preserves the same wait behavior, since the `until` pipeline won't exit by itself. E.g.

```
-      allowFromLighthouse.succeed("ping -c10 10.0.100.2")
-      allowAny.succeed("ping -c10 10.0.100.3")
+      ping_check(allowFromLighthouse, "10.0.100.2", timeout=10)
+      ping_check(allowAny, "10.0.100.3", timeout=10)
```

^ This is nearly instant instead of 20 seconds.

The failing pings can be given a timeout with `-W1` so they exit faster:

```
-      allowAny.fail("ping -c3 10.0.100.4")
-      allowToLighthouse.fail("ping -c3 10.0.100.2")
+      allowAny.fail("ping -c3 -W1 10.0.100.4")
+      allowToLighthouse.fail("ping -c3 -W1 10.0.100.2")
```

These now take at most 3 seconds per line instead of several seconds.

With all these optimizations the test now takes **120 seconds** locally on my machine.

I can either PR this to master and you'll have to rebase over the changes, or you can fold this into your PR here.
