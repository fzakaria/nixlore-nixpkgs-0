From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Wed, 29 Apr 2026 04:26:22 +0000
Message-ID: <511900.c4340786275@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4340786275
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Deno is failing on all architectures:

Which is weird given that #514057 was merged and I built *y798yar53dzh8kg7chlw1h14019dvnfq-deno-2.7.13* earlier today (still sitting around, not gc'd).
Pulling the current *master* wants to build *565b30wcw1ib6qfqn2snkfpy1b42y8xx-deno-2.7.13* which is basically the same with the meta change of said PR:

```diff
- /nix/store/qxg1wcwgg8s8hj4xizwp4bklnvx10wdn-deno-2.7.13.drv:{out}
+ /nix/store/sjhpasyj5b6vfighqgwk8kjfv93s6pr0-deno-2.7.13.drv:{out}
• The input derivation named `rusty-v8-147.2.1` differs
-   /nix/store/4sj3ibfxnfzj3m4g1ljwiyg76h9dpd4b-rusty-v8-147.2.1.drv:{out}
+   /nix/store/njixb5vkjvwylmlghhvvxrcqnn3h59j9-rusty-v8-147.2.1.drv:{out}
  • The environments do not match:
+       requiredSystemFeatures=big-parallel
• Skipping environment comparison
```

So at least in terms of "does it compile" the answer is "yes" for *x86_64-linux*.
I cannot confirm the same for *aarch64-linux* since I don't have the memory to build most of *this* stuff on that platform.
