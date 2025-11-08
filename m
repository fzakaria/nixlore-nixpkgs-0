From: "liveifsh" <liveifsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devenv
Date: Sat, 08 Nov 2025 11:44:58 +0000
Message-ID: <459720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459720
X-GitHub-Login: liveifsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Include pkgs.devenv into environment.systemPackages and execute `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312729093

### Relevant log output
```console
devenv>    Compiling devenv-cache-core v1.9.1 (/build/source/devenv-cache-core)
devenv>    Compiling devenv-eval-cache v1.9.1 (/build/source/devenv-eval-cache)
devenv>    Compiling devenv-tasks v1.9.1 (/build/source/devenv-tasks)
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>   --> devenv-eval-cache/src/command.rs:97:16
devenv>    |
devenv> 97 |               && let Ok(Some(output)) =
devenv>    |  ________________^
devenv> 98 | |                 query_cached_output(self.pool, &cmd_hash, &self.extra_paths).await
devenv>    | |__________________________________________________________________________________^
devenv>    |
devenv>    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>    --> devenv-eval-cache/src/internal_log.rs:170:12
devenv>     |
devenv> 170 |           if let InternalLog::Msg {
devenv>     |  ____________^
devenv> 171 | |             level: Verbosity::Error,
devenv> 172 | |             msg,
devenv> 173 | |             ..
devenv> 174 | |         } = self
devenv>     | |________________^
devenv>     |
devenv>     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>    --> devenv-eval-cache/src/internal_log.rs:185:12
devenv>     |
devenv> 185 |           if let InternalLog::Msg {
devenv>     |  ____________^
devenv> 186 | |             level: Verbosity::Error,
devenv> 187 | |             msg,
devenv> 188 | |             ..
devenv> 189 | |         } = self
devenv>     | |________________^
devenv>     |
devenv>     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>    --> devenv-tasks/src/task_state.rs:122:16
devenv>     |
devenv> 122 |             if let Some(env) = value.get("devenv").and_then(|d| d.get("env"))
devenv>     |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
devenv>     |
devenv>     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>    --> devenv-tasks/src/task_state.rs:123:20
devenv>     |
devenv> 123 |                 && let Some(env_obj) = env.as_object()
devenv>     |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
devenv>     |
devenv>     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> error[E0658]: `let` expressions in this position are unstable
devenv>    --> devenv-tasks/src/tasks.rs:441:40
devenv>     |
devenv> 441 | ...                   && let Some(output_value) = output.as_object()
devenv>     |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
devenv>     |
devenv>     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
devenv>
devenv> For more information about this error, try `rustc --explain E0658`.
devenv> error: could not compile `devenv-eval-cache` (lib) due to 3 previous errors
devenv> warning: build failed, waiting for other jobs to finish...
devenv> error: could not compile `devenv-tasks` (lib) due to 3 previous errors
error: builder for '/nix/store/h6nl8bx7kig40s7gz81yvcn7g8x6ifar-devenv-1.9.1.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/q5jj0haksjnaa7qjl49rm9b3gbyjq603-devenv-1.9.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/32w5d4i7l0hp5a32kp6z64mp1idzzfhl-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/swr5mxidp5m1r3ixgmq78fg1mrilj55v-nixos-system-livefish-laptop-25.05.20251107.6faeb06.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251104.ca534a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/5xlv8zvz1m19x9hx1ilyw0as7z7l8q4x-source`

### Notify maintainers

@domenkozar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459720
