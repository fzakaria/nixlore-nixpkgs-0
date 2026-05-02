From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 02 May 2026 20:14:21 +0000
Message-ID: <506184.c4364633685@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4364633685
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens 
My goal in this PR is to make a correct package the easiest thing to come up with.
My rationale is that nix's `sandbox` must be enabled
when one cares about determinism/reproducibility.
and `erlangDeterministicBuilds == true` is useless when using nix's `sandbox`:

> deterministic - Omit the options and source tuples in the list returned by Module:module_info(compile), and reduce the paths in stack traces to the module name alone. This option will make it easier to achieve reproducible builds.

Source: https://www.erlang.org/doc/apps/compiler/compile.html

From my somewhat limited experience in packaging Elixir in Nix,
I don't know of any case where a Nix packager would need `erlangDeterministicBuilds == true`.
But, I do know first hand that `erlangDeterministicBuilds == true` as default subtly (and sometimes silently) breaks all packages relying on `module_info()`, laying a trap to nix packager who like me may have [to spend a lot of debugging time to understand what's wrong in nix whereas it works fine out of nix](https://github.com/surface-ui/surface/issues/762).

That's why I propose to stick to Erlang's default, which is to not enable `ERL_COMPILER_OPTIONS=deterministic` by default, which becomes important with that PR now exposing the correct `$out/src` (instead of `/build/source`) in `module_info()`.
