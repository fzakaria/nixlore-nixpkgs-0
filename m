From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Tue, 11 Aug 2026 23:38:17 +0000
Message-ID: <549947.rc3762512134@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752155758@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752155758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762512134
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +      type = lib.types.package;
> +      defaultText = lib.literalExpression "pkgs.llama-cpp";
> +      description = ''
> +        The llama-cpp package to use.
> +      '';
> +    };
> +
> +    ctxSize = lib.mkOption {

--ctx-size beeing the default i wouldnt say that an option called ctxSize is out of place. 
The only alternative i can think of is having model.settings."--ctx-size" = 1028; or interoplating it from some arbitrary name whitch is obviusly nonsense.

At this point having just 
extraSetttings = [
  "--ctx-size"
  "1028"
  ]

do you have any ideas as how to desighn the interface
