From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 00:00:25 +0000
Message-ID: <549947.rc3762615552@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752078434@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752078434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762615552
X-GitHub-Login: mr-kitten25565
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

I agree this would be nice but here i felt the same concern you voiced earlier that I'm inventing my own standard. 
How to structure this needs further discussion.
One thing i wanted to do by giving names is improve readability and it all being in extraFlags we are pretty much at the begining writing comands by hand.

currently i solved this like this in my config.
      extraFlags = [
        "--mmproj"
        "/mnt/Shared_Models/LFM/mmproj-LFM2.5-VL-1.6b-F16.gguf"
      ];
