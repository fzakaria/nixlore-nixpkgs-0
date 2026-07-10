From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-buildx: docker cannot locate docker-buildx binary
Date: Fri, 10 Jul 2026 00:53:35 +0000
Message-ID: <497647.c4930952414@nixpkgs.nixlore.dev>
In-Reply-To: <497647@nixpkgs.nixlore.dev>
References: <497647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497647#issuecomment-4930952414
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I had had to do the linking myself as well at one point, but it's definitely been fixed _for me_ for a good bit now (meaning, works w/out any link in my .docker folder).

The first fix https://github.com/NixOS/nixpkgs/pull/494539 was later updated with https://github.com/NixOS/nixpkgs/pull/506055 - both of these appear to have made it to stable.

This is a bit of a sticky situation (unfortunately, ddev does not officially support Nix). I feel as though there was one operation that the error can be displayed, but it did NOT have an impact on ddev operation - I'll keep my eyes open and try to find that again, assuming I'm not imagining it. There is yet another condition where some specific ddev add-on was using a specific buildx extension in a Dockerfile copy command that was failing, but I was able to function w/out that add-on (it was one of the selenium testing ones), and it appears you are only trying a basic set of containers.

As zarybnicky pointed out: docker on Nix is patched in order to locate the plugin binaries that are installed. The way that it is done, any packages that include the docker cli library will also require a corresponding patch - or, as you have found, need to be able to find/use the buildx binary via `~/.docker/cli-plugins`.

For reference, check out the docker build file, where the [env var](https://github.com/NixOS/nixpkgs/blob/f41139487b988aa845507fccba5e9f5037057ef5/pkgs/applications/virtualization/docker/default.nix#L262) is set up for the wrapper and then the [applied patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/cli-system-plugin-dir-from-env.patch#L29) to read that env var.

Without the link present, does `ddev utility dockercheck` function for you w/out any errors? Just to eliminate any possibility of e.g. custom Dockerfile commands trying to run, that might help isolate the issue. If that works, what step does it stop on when you do a `DDEV_DEBUG=true ddev start`?

If we were to expect binaries to link into the user folders, I would tend to lean toward docker (having the non-standard includes) to be doing something to specifically remedy its unusual configuration for these use cases - I did search the packages repo, but haven't found any other projects that include a similar patch.

One last note, should it be helpful - I had been using home manager with this snippet that I'd come across:
```nix
home.file = {
  ".docker/cli-plugins/docker-buildx" = {
    source = "${pkgs.docker-buildx}/libexec/docker/cli-plugins/docker-buildx";
  };
  ".docker/cli-plugins/docker-compose" = {
    source = "${pkgs.docker-compose}/libexec/docker/cli-plugins/docker-compose";
  };
};
```
FWIW, [1.25.3](https://github.com/NixOS/nixpkgs/pull/539083) will hopefully merge soon - that'll at least clarify any potential issue due to versioning (should that still be a question).

1.25.3 is working for me (and fixes the broken "0 space available" warning I'd had):
```
...
/nix/store/v56hv3ahzh2hx8smq31cjrk6201hgyhn-ddev-1.25.3
<git:(nixos-unstable d407951447dc) > ./result/bin/ddev utility dockercheck
Docker platform: linux-docker
docker buildx version 0.31.1 (/nix/store/cwmgn95y2w2ljqcyfkw5hhaha0243r6y-docker-buildx-0.31.1/libexec/docker/cli-plugins/docker-buildx) meets requirements for minimum 0.17.0
Using Docker context: default
Using Docker host: unix:///var/run/docker.sock
TLS not configured (no DOCKER_TLS_VERIFY or DOCKER_TLS)
Docker version: 29.6.0
Docker API version: 1.55
Able to run simple container that mounts a volume.
Able to use internet inside container.
docker buildx is working correctly (trivial build succeeded)
Docker authentication is configured correctly
```
Sorry for the wall of text, but I hope it helps isolate what we're running into here.
