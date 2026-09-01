From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Tue, 01 Sep 2026 02:41:21 +0000
Message-ID: <557475.c5488052027@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5488052027
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use this in a cross-built riscv64 system (from x86_64-linux) but it wasn't happy:

```
       … while evaluating definitions from `/nix/store/mdizll9q20q329ph2i9mcws8x5iflq14-source/nixos/modules/services/continuous-integration/github-runner/service.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'linux-riscv64' missing
       at «github:colemickens/nixpkgs/8c2b523»/pkgs/development/compilers/dotnet/binary/build-dotnet.nix:213:56:
          212|         packages = map forceSDKEval (
          213|           commonPackages ++ hostPackages.${hostRid} ++ targetPackages.${targetRid}
             |                                                        ^
          214|         );
```
