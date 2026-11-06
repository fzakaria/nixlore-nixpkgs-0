From: "vassilit" <vassilit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Fri, 06 Nov 2026 06:03:36 +0000
Message-ID: <583508.rc4489535534@nixpkgs.nixlore.dev>
In-Reply-To: <583508.rc4478690955@nixpkgs.nixlore.dev>
References: <583508@nixpkgs.nixlore.dev> <583508.rc4478690955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508#discussion_r4489535534
X-GitHub-Login: vassilit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -76,19 +73,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # Otherwise tries to access /usr.
> -  prefixKey = "--prefix=";
> +  prefixKey = "PREFIX=";
>  
> -  sconsFlags = lib.optionals (!withGui) [ "--without-gui" ];
> +  sconsFlags =
> +    lib.optionals (!withGui) [ "--without-gui" ]
> +    ++ lib.optionals withGui [ "--allow-externally-managed" ];

Thank you for the full test (as I personally only use /nix sometimes on Fedora).

No, it's all good for this release. We probably need to refine a bit the Python package installation, upstream, in the next release.
