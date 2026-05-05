From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Tue, 05 May 2026 01:40:07 +0000
Message-ID: <515928.c4375914244@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#issuecomment-4375914244
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

omg I shoulda checked on this sooner 😓 

> I was hoping to modify release-lib to support a matrix of (e.g.) cudaCapabilities sets.
> That would be a lot more convenient after moving cuda* config to the elaborated system/hostPlatform.

oh that's a better north star than what I was trying to achieve. Would you be willing to share more info? I can try to raise a rev2

for more context, my goal was to avoid expensive build times https://github.com/anduril/jetpack-nixos/pull/495#issuecomment-4356930615

> Note that nix-community no longer hosts any cuda jobsets. Cf. nixos-cuda.org

thanks for the lead, I'll take a look at how they setup their infra
https://github.com/nixos-cuda/infra

> Also, kindly, confirm the PR description is human-written

unfortunatly, this time the PR description is claude written based off CONTRUBUTING.md and human edited and verified. I was a little over-reliant on the agent to manage the sparse checkout stuff and didn't have the `gh` cli properly denylisted so the agent eagerly pushed up the PR.

Here is a copy of what I have ran so far to validate. LMK if there's a better approach to test here

```bash
$ nix-instantiate --eval --strict --expr 'builtins.attrNames (builtins.functionArgs (import ./pkgs/top-level/release-cuda.nix))'

[ "cudaCapabilities" "nixpkgsArgs" "supportedSystems" "variant" ]
```
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["aarch64-linux"]' -A cudaPackages.cuda_cudart.aarch64-linux

warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/pigksq5nf494rivck9rrb5ak03chcn8z-cuda12.9-cuda_cudart-12.9.79.drv
```
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["aarch64-linux"]' --arg cudaCapabilities '["8.7"]' -A cudaPackages.cuda_cudart.aarch64-linux
error:
       … while evaluating a branch condition
         at /home/reap/Desktop/nixpkgs-cuda-pr/lib/attrsets.nix:1188:11:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |           ^
         1189|         );

       … in the left operand of the AND (&&) operator
         at /home/reap/Desktop/nixpkgs-cuda-pr/lib/attrsets.nix:1188:28:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                            ^
         1189|         );

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cudaPackages_12_9.backendStdenv has failed assertions:
       - Requested Jetson CUDA capabilities (["8.7"]) require hostPlatform (x86_64-linux) to be aarch64-linux
       - Requested pre-Thor (10.1) Jetson CUDA capabilities (["8.7"]) require computed NVIDIA hostRedistSystem (linux-x86_64) to be linux-aarch6
```
```bash
$ nix run nixpkgs#nix-eval-jobs -- pkgs/top-level/release-cuda.nix --arg supportedSystems '["aarch64-linux"]' --arg cudaCapabilities '["8.7"]'
warning: unknown setting 'allowed-users'
warning: unknown setting 'trusted-users'
error:
       … while evaluating recurseForDerivations

       error: expected a Boolean but found a set: { }
{"attr":"cudaPackages","attrPath":["cudaPackages"],"error":"error:\n       … while evaluating recurseForDerivations\n\n       error: expected a Boolean but found a set: { }","fatal":false}
```
