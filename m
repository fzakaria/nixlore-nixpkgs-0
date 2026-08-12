From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 08:10:01 +0000
Message-ID: <549947.rc3764664481@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752078434@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752078434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3764664481
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -95,6 +198,95 @@ in
> [...]
> +                  { config, ... }:
> +                  {
> +                    options = sharedOptions // {
> +                      model = lib.mkOption {
> +                        type = lib.types.path;
> +                        description = ''
> +                          Path to the GGUF model file.
> +                        '';

if we go the nix config -> ini file that's fed to llama.cpp route it can essentially be the RFC-42 `settings.<whatever_the_program_wants>` approach
