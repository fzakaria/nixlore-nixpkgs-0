From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 15:17:39 +0000
Message-ID: <432529.rc2267102929@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.a8bc69d82775@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.a8bc69d82775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2267102929
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -47,6 +47,10 @@
>    ./config/xdg/sounds.nix
>    ./config/xdg/terminal-exec.nix
>    ./config/zram.nix
> +  ./contracts/default.nix

for the record, despite this line the error i get building the manual (`(cd nixos/; nix-build release.nix -A manual.x86_64-linux)`) is:

```
error:
       … while calling the 'deepSeq' builtin
         at /home/kiara/code/nixpkgs/lib/customisation.nix:478:35:
          477|     in
          478|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          479|

       … while evaluating the attribute 'outPath'
         at /home/kiara/code/nixpkgs/lib/customisation.nix:467:13:
          466|           value = commonAttrs // {
          467|             outPath = output.outPath;
             |             ^
          468|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'contracts' missing
       at /home/kiara/code/nixpkgs/nixos/modules/services/web-apps/stash.nix:435:16:
          434|       jwtSecretKeyFile = mkOption {
          435|         type = config.contracts.secret.consumer;
             |                ^
          436|         description = "Path to file containing a secret used to sign JWT tokens.";
```

not sure how this happened.
