From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: always --update --host shebangs
Date: Sun, 22 Feb 2026 16:10:57 +0000
Message-ID: <481311.c3941288307@nixpkgs.nixlore.dev>
In-Reply-To: <481311@nixpkgs.nixlore.dev>
References: <481311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481311#issuecomment-3941288307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like it would produce incorrect results when you have e.g. a `foo-config` for the build platform without split outputs and are specifically doing `patchShebangs --build` on it?

I think that executables like `foo-config`, that we actually might rely upon, are generated only after the configure phase, in order to know what `$prefix` etc. to use. I can imagine a situation where it is an executable shell script during the patch/configure phase, and upstream's build scripts embed in it the correct `$prefix` or whatever. In that case, there shouldn't be a need for us to patch its shebangs, as we are not running it during build, and it would be simpler to let stdenv patch the shebang of it in the standard `fixupPhase`.

OTH, the (more likely IMO) situation encountered in `curl` and `lirc`, is that the upstream source has a directory with shell scripts that are used both for build and host platforms. In that case, there is no choice but to patch the shebangs with `--host --update` during `postFixup`, as done in #493000 and #493004 .

There is a 3rd, (very rare IMO) scenario, which is: Along with other build scripts, upstream puts in the source a `foo-config` executable file, which also gets substituted for values like `$prefix` during the build; a Nix packager tells the builder to run `patchShebangs` during `patchPhase` to make the other build scripts work, and consequently `foo-config` ends up in `$out/bin` with a host shebang instead of a build platform shebang (due to this patch).

If the scenario above actually exists, we can always modify that Nix expression to run `patchShebangs --update --build $out/bin/foo-config`, or even better to split outputs properly.

If this sounds convincing enough, I can write something a bit more concise in the commit message - if it will help.
