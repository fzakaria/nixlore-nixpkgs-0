From: "dlovell" <dlovell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dockerTools.buildImage`: unexpected behavior of `Env` values for multi-layer images
Date: Sat, 25 Oct 2025 20:55:01 +0000
Message-ID: <455641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455641
X-GitHub-Login: dlovell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`Env` values that "overwrite" previous (via `fromImage`) layers are "lost" when `--env`/`--env-file` passed to `docker run`

### Steps to reproduce

with the following script named `multi-layer.nix`
```
with import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/25.05.tar.gz) {};
let
  image0 = dockerTools.buildImage {
    name = "image0";
    copyToRoot = buildEnv {
      name = "image0Env";
      paths = [ pkgs.nix pkgs.bashInteractive ];
      pathsToLink = [ "/bin" ];
    };
    config = {
      Entrypoint = [ "${pkgs.bashInteractive}/bin/bash" ];
      WorkingDir = "/work";
      Env = [ "IMAGE0_VAR=first-write" ];
    };
  };
  image1 = dockerTools.buildImage {
    name = "image1";
    fromImage = image0;
    copyToRoot = buildEnv {
      name = "image1";
      paths = [ pkgs.coreutils ];
      pathsToLink = [ "/bin" ];
    };
    config = {
      Entrypoint = ["/bin/bash" ];
      Env = [ "IMAGE0_VAR=overridden" "IMAGE1_VAR=first-write" ];
    };
  };
in dockerTools.buildImage {
  name = "image2";
  fromImage = image1;
  config = {
    Entrypoint = ["/bin/bash" ];
    Env = [ "IMAGE1_VAR=overridden" "IMAGE2_VAR=first-write" ];
  };
}
```

run
```
image_name=$(docker load --input "$(nix build --no-link --print-out-paths --file multi-layer.nix)" | awk '{print $3}')
echo "$image_name"
docker run "$image_name" -c env | grep VAR | sort
docker run --env IMAGE0_VAR=set-with-env "$image_name" -c env | grep VAR | sort
docker run --env OTHER_VAR=set-with-env "$image_name" -c env | grep VAR | sort
```

to see
```# echo "$image_name"
image2:d8cgisbz19pd7261kzpd84gmibdh6l70
# docker run "$image_name" -c env | grep VAR | sort
IMAGE0_VAR=overridden
IMAGE1_VAR=overridden
IMAGE2_VAR=first-write
# docker run --env IMAGE0_VAR=set-with-env "$image_name" -c env | grep VAR | sort
IMAGE0_VAR=set-with-env
IMAGE1_VAR=first-write
IMAGE2_VAR=first-write
# docker run --env OTHER_VAR=set-with-env "$image_name" -c env | grep VAR | sort
IMAGE0_VAR=first-write
IMAGE1_VAR=first-write
IMAGE2_VAR=first-write
OTHER_VAR=set-with-env
```


### Expected behaviour

i would expect `--env`/`--env-file` to act like another layer's `Env`, not to cause all overwrites to be lost

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-76060903-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5j5y90a6m6jssvg2xybf86xgkjfa4zab-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455641
