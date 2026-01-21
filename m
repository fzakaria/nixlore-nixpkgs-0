From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 08:30:29 +0000
Message-ID: <481927.rc2711483607@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711483607
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +      requests
> +      pyjwt
> +      cryptography
> +    ]
> +    ++ qrcode.optional-dependencies.pil
> +    ++ django-allauth.optional-dependencies.socialaccount;
> +
> +  frontend = callPackage ./frontend.nix { };

How about directly defining `frontend` in passthru? We can also move `dependencies` to where it normally is and reference it in `postInstall` with `finalAttrs` (it's [already in passthru](https://github.com/NixOS/nixpkgs/blob/8558d832518cce18ac32a9e4c4ae9e4b25982eae/pkgs/development/interpreters/python/mk-python-derivation.nix#L417)).
