From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Tue, 29 Jul 2025 09:06:28 +0000
Message-ID: <427953.c3131419706@nixpkgs.nixlore.dev>
In-Reply-To: <427953@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#issuecomment-3131419706
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I discovered the executable path in the test ends up with '/target/debug', maybe we need to change this?

cargo test expects the binary to be there I think its fine
```
---- plugins::config::some stdout ----
=== stderr
Error: Plugin failed to decode: invalid value: integer `103`, expected variant index 0 <= i < 8
    Diagnostic severity: error
diagnostic code: nu::shell::plugin_failed_to_decode
thread 'plugins::config::some' panicked at tests/plugins/config.rs:35:5:
assertion failed: actual.out.contains("some/path")



---- plugins::stress_internals::test_exit_early_local_socket stdout ----
=== stderr
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
Error:   × Plugin `stress_internals` closed unexpectedly
  help: the plugin may have experienced an error. Try loading the plugin again
        with `plugin use 'stress_internals'`
thread 'plugins::stress_internals::test_exit_early_local_socket' panicked at tests/plugins/stress_internals.rs:132:5:
assertion failed: result.err.contains("--local-socket")



---- plugins::stress_internals::test_failing_local_socket_fallback stdout ----
=== stderr
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
thread 'plugins::stress_internals::test_failing_local_socket_fallback' panicked at tests/plugins/stress_internals.rs:72:5:
assertion `left == right` failed: count of --local-socket
  left: 1
 right: 0



---- plugins::stress_internals::test_local_socket stdout ----
=== stderr
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-5057-131467989/source/target/debug/nu_plugin_stress_internals", "--stdio"]
thread 'plugins::stress_internals::test_local_socket' panicked at tests/plugins/stress_internals.rs:40:5:
assertion failed: result.err.contains("--local-socket")
```
The 3 failing cases under `plugins::stress_internals` all have [`STRESS_ADVERTISE_LOCAL_SOCKET` set](https://github.com/nushell/nushell/blob/2e4900f08504c96365b0c85aa5076dff864ce2e6/tests/plugins/stress_internals.rs#L31). Maybe it wants to create a socket outside of allowed sandbox paths [here](https://github.com/nushell/nushell/blob/2e4900f08504c96365b0c85aa5076dff864ce2e6/crates/nu_plugin_stress_internals/src/main.rs#L57)?

Haven't checked `plugins::config::some` yet.

Pinging @NixOS/darwin-maintainers for some help

I'm not sure sandbox issues on darwin is blocking or not. If not, feel free to merge and we can open another PR to address this :)
