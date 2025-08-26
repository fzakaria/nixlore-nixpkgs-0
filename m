From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 19:19:25 +0000
Message-ID: <437208.c3225434324@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225434324
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure… I think we are likely to batch up more for test driver reasons than for kernels. Changes to kernel packaging are less common than changes to random Python stuff or QEMU or whatever (though they do happen and we have had recent mishaps). So it would be `nixos-test-driver-updates`, but that’s not really a thing that gets _updated_ per se, and kernels also don’t affect the driver itself, so… `staging-nixos-tests`? I would be fine with that, though `staging-nixos` seems more elegant to me.

The way I understood this is, that the only time-critical thing is the kernel. Everything else could go into staging. Thus, the reason for existence for that branch is the kernel, not the nixos testing infrastructure.

Now, with the frequency of updates involved, it sounds like we should just add the label and redirect non-kernel-nixos-test-driver-rebuilds to staging, while doing the kernel updates as before.

That's basically:
1. Rebuilding all NixOS tests should be a a reason to target staging.
2. The Linux Kernel, carefully spread out, is exempt from both the NixOS rebuild check *and* the package rebuild numbers and goes into master directly.

The "let's add changes to the nixos-test-driver to the *existing* batching mechanism" only really makes sense if the kernel updates are more frequent than the nixos-test-driver changes.
