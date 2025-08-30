From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: holos: build failure in restricted environment (Darwin)
Date: Sat, 30 Aug 2025 15:48:33 +0000
Message-ID: <438457.c3239360003@nixpkgs.nixlore.dev>
In-Reply-To: <438457@nixpkgs.nixlore.dev>
References: <438457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438457#issuecomment-3239360003
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter I can reproduce this issue. The CI checks all passed during review of #384434, but when executing,

```sh
nix build .#holos \
--option sandbox true \
--keep-failed \
-L \
--rebuild
```

on `aarch64-darwin` from the latest nixpkgs the build fails during the checkPhase because a holos-vendored go dependency (modernc.org/libc) attempts to read `/etc/protocols` during package initialization, before running any test code, which is, of course, blocked when sandboxing is enabled.

We should modify the package builder to document this

```nix
# vendored modernc.org/libc tries to read /etc/protocols during package initialization
doCheck = false;
```

even though it is unfortunate to have to completely disable the tests.

If you need to build this derivation manually before this is fixed, you can either manually disable the checkPhase in the package builder as above or execute it outside the sandbox

```sh
nix build .#holos \
--option sandbox false \
-L \
--rebuild
```

```sh
nix build .#holos.passthru.tests.version \
--option sandbox false \
-L \
--rebuild
```

should return

```sh
...
holos> 0.104.1
```

cc @jeffmccune , but I would imagine it's going to be impractical to develop holos in such a manner that the majority of its test suite will respect the nix sandbox.
