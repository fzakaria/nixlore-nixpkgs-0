From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fix sshd.conf check referencing package's extra outputs
Date: Wed, 14 Jan 2026 21:45:21 +0000
Message-ID: <479779.c3751856981@nixpkgs.nixlore.dev>
In-Reply-To: <479779@nixpkgs.nixlore.dev>
References: <479779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479779#issuecomment-3751856981
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR, `nix derivation show` for the check's `drvPath` listed the openssh package in inputDrvs with the `dev` output:

Derivation before
```json
{
  "/nix/store/wkz5fxihrab4asn1192y7zh83kxbp75f-check-sshd-config.drv": {
    "args": [
      "-e",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "builder": "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildCommand": "sshd -G -T -C lport=22 -f /nix/store/bnmnm4khmwar8j22ffdi3gfkyb8c3l94-sshd.conf-final > /dev/null\n\ntouch $out\n",
      "buildInputs": "",
      "builder": "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "mesonFlags": "",
      "name": "check-sshd-config",
      "nativeBuildInputs": "/nix/store/d0b49cb83fdxwxc79dnlig8k552akd2b-openssh-10.2p1-dev",
      "out": "/nix/store/nbwvhwi5gfzim2ms902qypr67crbvh7l-check-sshd-config",
      "outputs": "out",
      "passAsFile": "buildCommand",
      "patches": "",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/nix/store/wx5ivjgmzwl9222fpdy5h0c1ysa9cldn-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux"
    },
    "inputDrvs": {
      "/nix/store/i0lswaixfnfr6j3qr9xrij8nq93rp9b5-bash-5.3p3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/ig5c9rspwkmxyg1h4raj7xnrk6p7y6bv-openssh-10.2p1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "dev"
        ]
      },
      "/nix/store/p3i2z4il8m40yvw49sdl6c4iww5rzah3-sshd.conf-final.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/vw3xlfak0vhm9ipyb6qs3b3wrd9nz52n-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "check-sshd-config",
    "outputs": {
      "out": {
        "path": "/nix/store/nbwvhwi5gfzim2ms902qypr67crbvh7l-check-sshd-config"
      }
    },
    "system": "x86_64-linux"
  }
}
```
With this PR, `inputDrvs` points to the package's `out' output:

Derivation after
```json
{
  "/nix/store/wz7qq6dky1i847nhwxa6sqmqslzl42sb-check-sshd-config.drv": {
    "args": [
      "-e",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "builder": "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildCommand": "sshd -G -T -C lport=22 -f /nix/store/bnmnm4khmwar8j22ffdi3gfkyb8c3l94-sshd.conf-final > /dev/null\n\ntouch $out\n",
      "buildInputs": "",
      "builder": "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "mesonFlags": "",
      "name": "check-sshd-config",
      "nativeBuildInputs": "/nix/store/qhm81ph6lv2g7y9rs9mvzqhn7vgg5bnx-openssh-10.2p1",
      "out": "/nix/store/y5crfsynrkgia1614rvs4gychc7d9s9a-check-sshd-config",
      "outputs": "out",
      "passAsFile": "buildCommand",
      "patches": "",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/nix/store/wx5ivjgmzwl9222fpdy5h0c1ysa9cldn-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux"
    },
    "inputDrvs": {
      "/nix/store/i0lswaixfnfr6j3qr9xrij8nq93rp9b5-bash-5.3p3.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/ig5c9rspwkmxyg1h4raj7xnrk6p7y6bv-openssh-10.2p1.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/p3i2z4il8m40yvw49sdl6c4iww5rzah3-sshd.conf-final.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/vw3xlfak0vhm9ipyb6qs3b3wrd9nz52n-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "check-sshd-config",
    "outputs": {
      "out": {
        "path": "/nix/store/y5crfsynrkgia1614rvs4gychc7d9s9a-check-sshd-config"
      }
    },
    "system": "x86_64-linux"
  }
}
```
(other paths might have changed because the first example is using whatever commit from nixos-unstable my system is currently on)

What I don't understand is why the `dev` output is used for `nativeBuildInputs` in the first place, though?
I thought it was meant for tools required during the build phase (for the check phase there's `nativeCheckInputs`) that need to be executable on the build platform (and be able to compile to the target platform IIRC).
