From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Fri, 04 Sep 2026 22:33:23 +0000
Message-ID: <507455.rc3938303701@nixpkgs.nixlore.dev>
In-Reply-To: <507455.rc3923078711@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.rc3923078711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3938303701
X-GitHub-Login: ilkecan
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

> This file is very similar to the already existing hardcode-gsettings.cocci. Except it also has some differences which seem unrelated (" ## "schema_source = NULL"; vs " ## "schema_source";). Can you explain where these come from?

Those declaration differences are required by the control flow. In the existing hardcoded-first transformation, both autoptr variables are assigned unconditionally. 

In the default-first transformation, `schema` may be tested before the default-source lookup assigns it, while `schema_source` is assigned only on the fallback path. Since both variables use `g_autoptr` cleanup, they must be initialized to `NULL` so those paths do not read or clean up uninitialized pointers.

> If we still need to keep both behaviours around, is it possible to merge both scripts into one, and use some preprocessor to choose one codepath over the other? Or is this a bad idea?

It could be possible to select between two rule sets in one file, but the replacement bodies would still be duplicated for each constructor. That would reduce the number of files without reducing much code and would make the rules harder to follow. I think separate files are clearer if we decide both variants are needed.
