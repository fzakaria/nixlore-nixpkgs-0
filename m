From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Tue, 16 Jun 2026 16:50:38 +0000
Message-ID: <517382.rc3422530347@nixpkgs.nixlore.dev>
In-Reply-To: <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.patch.b7cd9bb86444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3422530347
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
> @@ -70,8 +70,10 @@ let
>          ];
> 
>      in
> +    # The intermediate format can't express an empty string, so emit a sentinel
> +    # that generate-config.pl rewrites to CONFIG_<key>="".

But we control the intermediate format, don't we?  Couldn't we just change it?
