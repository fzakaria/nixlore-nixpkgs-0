From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-test-driver: unbreak eval on macOS
Date: Thu, 23 Apr 2026 11:11:14 +0000
Message-ID: <512733.rc3130334618@nixpkgs.nixlore.dev>
In-Reply-To: <512733.rc3130318252@nixpkgs.nixlore.dev>
References: <512733@nixpkgs.nixlore.dev> <512733.rc3130318252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512733#discussion_r3130334618
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -59,14 +60,16 @@ buildPythonApplication {
> [...]
>    ]
>    ++ lib.optionals enableOCR [
>      imagemagick_light
>      tesseract4
> +  ]
> +  ++ lib.optionals stdenv.isLinux [
> +    vhost-device-vsock
>    ];

Aah, it's limited because `enableNspawn` and `enableOCR` are false by default, and perhaps(?) in most cases that remains.
