From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Mon, 10 Aug 2026 18:02:07 +0000
Message-ID: <549947.rc3752078434@nixpkgs.nixlore.dev>
In-Reply-To: <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3752078434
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

at least `--hf-repo` as another option would be good.

Other decent options for model in decending order of priority:

* `--mmproj` & `--no-mmproj`
* `--hf-repo-draft` & `--model-draft`
* `--hf-repo-v`, `--model-vocoder` (funnily enough this doesn't exist for the cli only the server)
* `--docker-repo`
* `--model-url`
* `--hf-file*`

Ideally some validation logic for mutally exclusive flags too
