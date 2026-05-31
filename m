From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 31 May 2026 20:35:35 +0000
Message-ID: <490985.c4588005526@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4588005526
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #487367 proposed adding an `enableTraefik` option to the `netbird` module, there's some extra considerations regarding dynamic configuration. If modules need to declare routing configuration, they would currently need to pick either `settings` or `files` since they are mutually exclusive. Here's a list of some possible approaches; not all of them are mutually exclusive:

- modules with an `enableTraefik` option utilize `files`, `settings` is not supported in conjunction (or vice versa)
- If `services.traefik.routing.files` are declared, `routing.dir` is not set, and `routing.settings` is, automatically merge contents of `files.settings` into `routing.settings`. Modules can declare `enableTraefik` options as `routing.files`, and it will work with either `routing.files` or `routing.settings`
- As was mentioned in the past, have `routing.settings` use `routing.files` behind the scenes instead of using a `filename` routing provider

Personally I would opt for the second approach - it makes things simpler for other modules, doesn't limit the user, or compromise on implementation of `settings`. I feel like the third approach is unnecessarily complex, since it brings the extra complexity of the `files` implementation with minimal benefit. The `routing.settings` option could gain the same upside of not requiring a restart of the traefik daemon to apply routing configuration changes by setting the `filename` routing provider to e.g. `/etc/traefik/traefik.yml` instead of the direct nix store path, and have `/etc/traefik.yml` be a symlink to the store path.
