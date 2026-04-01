From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddev: docker patch for default plugin locations must be included for proper plugin detection
Date: Wed, 01 Apr 2026 20:16:46 +0000
Message-ID: <494494.c4172722130@nixpkgs.nixlore.dev>
In-Reply-To: <494494@nixpkgs.nixlore.dev>
References: <494494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494494#issuecomment-4172722130
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that [per comments](https://github.com/NixOS/nixpkgs/pull/494539#issuecomment-4172402221) recently added in the PR, this seems not to have fixed the issue (somehow?!?).

On my system now:

```sh
# Wasn't sure how to see this, but using `strings` on ddev/docker got me these:
# for ddev:
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/mxwgq1pc30i8y3204gnp9n8q2j21msaf-ddev-1.25.1/bin/.ddev-wrapped' \
    --inherit-argv0 \
    --prefix 'DOCKER_CLI_PLUGIN_DIRS' ':' '/nix/store/3v41rm7w8r88zflagw42z4mvh28z0352-docker-buildx-0.31.1/libexec/docker/cli-plugins'

# for docker:
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/dgqgmm4xgh87pss11ykx1hbajvw23xfc-docker-29.3.0/libexec/docker/docker' \
    --prefix 'PATH' ':' '/nix/store/dgqgmm4xgh87pss11ykx1hbajvw23xfc-docker-29.3.0/libexec/docker:' \
    --prefix 'DOCKER_CLI_PLUGIN_DIRS' ':' '/nix/store/3v41rm7w8r88zflagw42z4mvh28z0352-docker-buildx-0.31.1/libexec/docker/cli-plugins:/nix/store/hpsqwn4k0b5zh79wxqsx7nd0rsij22v9-docker-compose-5.0.2/libexec/docker/cli-plugins'
    --prefix 'DOCKER_CLI_PLUGIN_DIRS' ':' '/nix/store/3v41rm7w8r88zflagw42z4mvh28z0352-docker-buildx-0.31.1/libexec/docker/cli-plugins'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------

$ ddev --version
ddev version v1.25.1

# without a ~/.docker/cli-plugins link:
$ ddev utility dockercheck
Docker platform: linux-docker
Docker buildx version check: compose build requires buildx 0.17.0 or later: docker CLI plugin "buildx" not found.
Please install buildx: https://github.com/docker/buildx#installing
Using Docker context: default
Using Docker host: unix:///var/run/docker.sock
TLS not configured (no DOCKER_TLS_VERIFY or DOCKER_TLS)
docker-compose: v5.0.2
Docker version: 29.3.0
Docker API version: 1.54
Able to run simple container that mounts a volume.
Able to use internet inside container.
Skipping buildx test due to earlier buildx version check error.
Docker authentication is configured correctly
Docker provider checks completed with warnings. Please address the issues above.

# after adding ~/.docker/cli-plugins via
$ ln -s $(dirname $(readlink -f $(which docker-buildx))) ~/.docker
$ ls -l ~/.docker
ls -l ~/.docker/cli-plugins
lrwxrwxrwx 1 wolcen users 91 Apr  1 15:52 /home/wolcen/.docker/cli-plugins -> /nix/store/3v41rm7w8r88zflagw42z4mvh28z0352-docker-buildx-0.31.1/libexec/docker/cli-plugins
$ ddev utility dockercheck
Docker platform: linux-docker
docker buildx version 0.31.1 meets requirements for minimum 0.17.0
Using Docker context: default
Using Docker host: unix:///var/run/docker.sock
TLS not configured (no DOCKER_TLS_VERIFY or DOCKER_TLS)
docker-compose: v5.0.2
Docker version: 29.3.0
Docker API version: 1.54
Able to run simple container that mounts a volume.
Able to use internet inside container.
docker buildx is working correctly (trivial build succeeded)
Docker authentication is configured correctly
```

`docker info` reports the buildx module in either case. W/out the link, it reports the full nix store path, with the link, it reports finding it via the home folder link.
