From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Thu, 03 Sep 2026 09:28:01 +0000
Message-ID: <507455.rc3923078711@nixpkgs.nixlore.dev>
In-Reply-To: <507455.patch.25da59fe711d@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.patch.25da59fe711d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3923078711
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

This file is very similar to the already existing `hardcode-gsettings.cocci`. Except it also has some differences which seem unrelated (`" ## "schema_source = NULL";` vs `" ## "schema_source";`). Can you explain where these come from?

If we still need to keep both behaviours around, is it possible to merge both scripts into one, and use some preprocessor to choose one codepath over the other? Or is this a bad idea?
