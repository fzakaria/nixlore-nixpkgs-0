From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sat, 20 Dec 2025 16:05:30 +0000
Message-ID: <441161.c3677924165@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3677924165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh well.  So I pushed the first part myself.  But even the two fixes combined, it still won't evaluate:
```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.gitlab.runner.x86_64-linux: error:
       … while evaluating a branch condition
         at /nix/store/iahxdjrd91xvy8lq63w6z0m87b4m4062-source/nixos/release-combined.nix:27:5:
           26|     set:
           27|     if builtins.isAttrs set then
             |     ^
           28|       if (set.type or "") == "derivation" then

       … while calling the 'isAttrs' builtin
         at /nix/store/iahxdjrd91xvy8lq63w6z0m87b4m4062-source/nixos/release-combined.nix:27:8:
           26|     set:
           27|     if builtins.isAttrs set then
             |        ^
           28|       if (set.type or "") == "derivation" then

       … while evaluating the option `nodes.gitlab-runner.system.build.toplevel':

       … while evaluating definitions from `/nix/store/iahxdjrd91xvy8lq63w6z0m87b4m4062-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.gitlab-runner.assertions':

       … while evaluating definitions from `/nix/store/iahxdjrd91xvy8lq63w6z0m87b4m4062-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.gitlab-runner.systemd.services.podman-nix-daemon-container.after':

       … while evaluating definitions from `/nix/store/iahxdjrd91xvy8lq63w6z0m87b4m4062-source/nixos/modules/virtualisation/oci-containers.nix':

       … while evaluating the option `nodes.gitlab-runner.virtualisation.oci-containers.containers.nix-daemon-container.imageFile':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot build '/nix/store/sgcqgrnb7qw1ynpmgn2mw4yk6xjy4sz7-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
 at /nix/store/hs4wbrfyacf88ypbj2vfr4bv5g4kniyd-hydra-perl-deps/lib/perl5/site_perl/5.40.0/Catalyst/Model/DBIC/Schema.pm line 526
 ```
