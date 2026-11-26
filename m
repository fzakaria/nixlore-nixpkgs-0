From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus/virtual-machine: drop old qemuImage builder
Date: Thu, 26 Nov 2026 02:15:40 +0000
Message-ID: <592593.c7180622032@nixpkgs.nixlore.dev>
In-Reply-To: <592593@nixpkgs.nixlore.dev>
References: <592593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592593#issuecomment-7180622032
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure yet what is happening, but when i try to upgrade a nixos-26.05 incus vm i'm getting the following error:
```
[root@garage1:/etc/nixos]# nix-channel --list 
nixos https://channels.nixos.org/nixos-26.11-small

[root@garage1:/etc/nixos]# nixos-rebuild boot 
building the system configuration...
error:
       … while evaluating a branch condition
         at /nix/store/nd7yjfzkj3792gpacx4v6qfkvw2wzgax-nixos-26.11-small/nixos/lib/asserts.nix:200:5:
          199|     in
          200|     if failedAssertions != [ ] then
             |     ^
          201|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"

       … while calling the 'catAttrs' builtin
         at /nix/store/nd7yjfzkj3792gpacx4v6qfkvw2wzgax-nixos-26.11-small/nixos/lib/asserts.nix:198:26:
          197|     let
          198|       failedAssertions = catAttrs "message" (filter (x: !x.assertion) assertions);
             |                          ^
          199|     in

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: evaluation aborted with the following error message: 'cannot find attribute 'system.build.qemuImage''
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
