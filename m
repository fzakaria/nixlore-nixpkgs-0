From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rqbit: init service module
Date: Fri, 23 Jan 2026 23:01:58 +0000
Message-ID: <483071.rc2723130998@nixpkgs.nixlore.dev>
In-Reply-To: <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
References: <483071@nixpkgs.nixlore.dev> <483071.patch.084807da0fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483071#discussion_r2723130998
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rqbit.nix b/nixos/tests/rqbit.nix

```console
nixpkgs ❯ nix build -f . nixosTests.rqbit
error:
       … while evaluating tree
         at /home/gep/nixpkgs/nixos/tests/all-tests.nix:120:12:
          119|         tree:
          120|         if tree ? recurseForDerivations && tree.recurseForDerivations then
             |            ^
          121|           mapAttrs (k: findTests) (removeAttrs tree [ "recurseForDerivations" ])

       … while evaluating the attribute 'config.result'
         at /home/gep/nixpkgs/lib/modules.nix:361:9:
          360|         options = checked options;
          361|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          362|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered
```
