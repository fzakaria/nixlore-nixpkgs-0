From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 03:08:27 +0000
Message-ID: <529355.rc3370638176@nixpkgs.nixlore.dev>
In-Reply-To: <529355.patch.0a8b91bf6acf@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev> <529355.patch.0a8b91bf6acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355#discussion_r3370638176
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -238,6 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ""
>    ];
>  
> +  strictDeps = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
This would take care of #528753 completely. And doing this here ensures the correct placement together (as seem to be commonly done in many nixpkgs modules).
