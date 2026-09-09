From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Wed, 09 Sep 2026 11:16:23 +0000
Message-ID: <507455.rc3967735094@nixpkgs.nixlore.dev>
In-Reply-To: <507455.rc3923078711@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.rc3923078711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3967735094
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-hardcode-gsettings-patch/default.nix b/pkgs/build-support/make-hardcode-gsettings-patch/default.nix
> @@ -59,8 +63,16 @@
> [...]
>    schemaExistsFunction ? null,
> +  preferDefaultSchemaSource ? false,
>  }:
>  
> +let
> +  spFile =
> +    if preferDefaultSchemaSource then
> +      ./hardcode-gsettings-default-first.cocci

ok, thanks.
