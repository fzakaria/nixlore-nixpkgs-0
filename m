From: "M3L6H" <M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp-words: init at 2025-06-26
Date: Fri, 01 Aug 2025 01:43:44 +0000
Message-ID: <429971.rc2246706241@nixpkgs.nixlore.dev>
In-Reply-To: <429971.rc2246523965@nixpkgs.nixlore.dev>
References: <429971@nixpkgs.nixlore.dev> <429971.rc2246523965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429971#discussion_r2246706241
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -333,6 +333,15 @@ in
> [...]
>    };
>  
> +  blink-cmp-words = super.blink-cmp-words.overrideAttrs {
> +    dependencies = [ self.blink-cmp ];
> +    nvimSkipModules = [
> +      "blink-cmp-words.dictionary"
> +      "blink-cmp-words.source"
> +      "blink-cmp-words.thesaurus"

Your comment made me double check. Turns out these aren't necessary. I had misunderstood the role of `nvimSkipModules`. I have removed it.
