From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Mon, 24 Aug 2026 06:31:24 +0000
Message-ID: <517382.rc3841146234@nixpkgs.nixlore.dev>
In-Reply-To: <517382.rc3422530347@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev> <517382.rc3422530347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3841146234
X-GitHub-Login: JamieMagee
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

I think I managed to make it work. An option name with no value now represents an empty string, so `LOCALVERSION` and `LOCALVERSION?` cover required and optional empty values. The sentinel is gone.
