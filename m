From: "gabschne" <gabschne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0
Date: Sat, 10 Oct 2026 10:29:18 +0000
Message-ID: <571093.c6096572666@nixpkgs.nixlore.dev>
In-Reply-To: <571093@nixpkgs.nixlore.dev>
References: <571093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571093#issuecomment-6096572666
X-GitHub-Login: gabschne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From v4.0.0, runtime-rs is default. I believe we should follow it.

I completely agree.

[As noted in the official docs](https://kata-containers.github.io/kata-containers/installation/):

> Kata Containers ships two runtimes side by side: the legacy Go runtime (src/runtime) and runtime-rs (src/runtime-rs), the Rust implementation of the containerd shim v2. Since the 4.0.0 release runtime-rs is the default and recommended choice. The Go runtime is still shipped and supported, but deprecated — see [Go runtime deprecation](https://kata-containers.github.io/kata-containers/migrating-config-go-runtime-to-runtime-rs/#go-runtime-deprecation).

[From the runtime deprecation docs](https://kata-containers.github.io/kata-containers/migrating-config-go-runtime-to-runtime-rs/#go-runtime-deprecation):

> It remains supported (no new features are being added) and selectable [...]

> Both runtimes are configured through a TOML configuration file, but the set of options each one understands is not identical. The configuration option set diverged as runtime-rs was built, so a configuration file written for the Go runtime is not guaranteed to behave identically (or even be fully honoured) when used with runtime-rs, and vice versa.

So if the package continues shipping or building the deprecated Go runtime for now, a warning note in the package documentation or description would be good, as users might expect the Rust runtime by default and run into issues when attempting to use 4.x-specific configuration options or features that aren't supported in the legacy runtime.

While I'd really like to help with updating the package and build setup, I'm not comfortable enough with Rust to refactor the derivation myself and would just be pointing AI at it, so switching the package over to `runtime-rs` is probably better left to someone with Rust experience.
