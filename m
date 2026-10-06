From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Tue, 06 Oct 2026 09:38:45 +0000
Message-ID: <569767.c6013529540@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#issuecomment-6013529540
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to reproduce [the test](https://github.com/NixOS/nixpkgs/pull/569767#issuecomment-5973455882). Here's what I tried:
```console
[nix-shell:~/.cache/nixpkgs-review/pr-569767-1/nixpkgs]$ nix shell --impure --expr 'let pkgs = import ./. { config = { problems.handlers.tensorflow.broken="warn"; }; }; in pkgs.python3.withPackages (ps: [ ps.vllm ps.vllm-tt-plugin ])'
evaluation warning: Package 'python3.14-tensorflow-2.21.0' in /home/julm/.cache/nixpkgs-review/pr-569767-1/nixpkgs/pkgs/development/python-modules/tensorflow/bin.nix:241 has the following problem: broken: This package is broken. See https://nixos.org/manual/nixpkgs/unstable#sec-problems
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'python3-3.14.7-env'
         whose name attribute is located at /home/julm/.cache/nixpkgs-review/pr-569767-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'chosenOutputs' of derivation 'python3-3.14.7-env'
         at /home/julm/.cache/nixpkgs-review/pr-569767-1/nixpkgs/pkgs/build-support/buildenv/default.nix:113:9:
          112|
          113|         chosenOutputs = map (drv: {
             |         ^
          114|           paths =

       … while calculating requiredPythonModules for python3.14-vllm-0.26.0:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: tensorflow-bin: unsupported configuration: x86_64-linux_314
```
Also, maybe (and I don't know if that can be done easily without a model) such test checking that the plugin can be loaded can be added in `passthru.tests`, eg. (draft not tested at all):
```nix
passthru = {
    tests = {
      loading =
        runCommand "vllm-tt-plugin-can-be-loaded"
          {
            nativeBuildInputs = [
              (python3.withPackages (ps: [ ps.vllm finalAttrs.finalPackage ]))
            ];
          }
          ''
            set -e
            <some vllm command> | grep -qF -- '- tt -> vllm_tt_plugin.entrypoints:platform_plugin'
            touch $out
          '';
    };
};
```
