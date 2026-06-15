From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Mon, 15 Jun 2026 08:50:29 +0000
Message-ID: <531744.rc3412182488@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.0ab8999464e6@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.0ab8999464e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3412182488
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
> @@ -0,0 +1,15 @@
> +{ vimUtils, mirth }:
> +
> +vimUtils.buildVimPlugin {
> +  pname = "mirth";
> +  inherit (mirth) version;
> +  src = mirth.vim;
> +  meta = {
> +    inherit (mirth.meta)

suggestion: The `description` and `longDescription` of the `mirth` package don't really fit for a vim plugin.
I'd suggest to override those here, e.g. something along the lines of "Syntax highlighting and filetype detection for the mirth programming language"
