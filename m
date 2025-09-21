From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 14:47:06 +0000
Message-ID: <443122.c3316041553@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3316041553
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OTOH it's already inconsistent whether to do `${kernel.version}-1.2.3` or `1.2.3-${kernel.version}`:

Right. It makes sense to standardize on `version` not containing the kernel version here, I think, because I believe that is what tooling like `nix-update` will look at, and because it does not seem justifiably part of the version of the package. In particular, I think the `version` in `linuxPackages.rtl8821cu` is just straight up a bug, in combination with its `passthru.updateScript`?

How do you feel about something like `pname = kernel.moduleName "rtl8821cu";`?

It is awkward that names are determined prior to build, and so cannot be affected by Bash hooks, but compositionality is a high price to pay here, and a complete builder function is quite a heavy‐weight way to address the need, so I’m hoping we can work out something comparably convenient/consistent that avoids it. The hardening flags, parallelism, and Make flags can be set by a hook, so we end up with just the strings `-${kernel.version}` and `++ kernel.moduleBuildDependencies`. Maybe shortening the name of `moduleBuildDependencies` and adding a helper for the `pname` gives us comparable uniformity and convenience while maintaining compositionality.
